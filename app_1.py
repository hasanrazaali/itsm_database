import gradio as gr
import pandas as pd
from sqlalchemy import create_engine
import plotly.express as px

# Database Connection
engine = create_engine(
    "mysql+mysqlconnector://root:All%40hisgr8_BIA@localhost/itsm"
)

# =========================
# KPI FUNCTIONS
# =========================

def total_incidents():

    query = "SELECT COUNT(*) as total FROM incident"

    df = pd.read_sql(query, engine)

    return f"Total Incidents: {df['total'][0]}"


# =========================
# PRIORITY ANALYSIS
# =========================

def priority_summary():

    query = '''
    SELECT priority_id, COUNT(*) as total
    FROM incident
    GROUP BY priority_id
    '''

    df = pd.read_sql(query, engine)

    fig = px.bar(
        df,
        x='priority_id',
        y='total',
        title='Incident Count by Priority'
    )

    return fig


# =========================
# STATUS ANALYSIS
# =========================

def status_summary():

    query = '''
    SELECT status_id, COUNT(*) as total
    FROM incident
    GROUP BY status_id
    '''

    df = pd.read_sql(query, engine)

    fig = px.pie(
        df,
        names='status_id',
        values='total',
        title='Incident Status Distribution'
    )

    return fig


# =========================
# CATEGORY ANALYSIS
# =========================

def category_summary():

    query = '''
    SELECT category_id, COUNT(*) as total
    FROM incident
    GROUP BY category_id
    '''

    df = pd.read_sql(query, engine)

    fig = px.bar(
        df,
        x='category_id',
        y='total',
        title='Incident Category Analysis'
    )

    return fig


# =========================
# MONTHLY TREND
# =========================

def monthly_trend():

    query = '''
    SELECT 
        DATE(created_at) as incident_date,
        COUNT(*) as total
    FROM incident
    GROUP BY DATE(created_at)
    ORDER BY incident_date
    '''

    df = pd.read_sql(query, engine)

    fig = px.line(
        df,
        x='incident_date',
        y='total',
        title='Incident Trend Over Time'
    )

    return fig


# =========================
# SQL QUERY RUNNER
# =========================

def run_query(user_query):

    try:

        df = pd.read_sql(user_query, engine)

        return df

    except Exception as e:

        return pd.DataFrame({
            "Error": [str(e)]
        })


# =========================
# GRADIO UI
# =========================

with gr.Blocks(theme=gr.themes.Soft()) as demo:

    gr.Markdown(
        """
        # ITSM Analytics Dashboard
        
        Incident | Problem | Change Analytics
        """
    )

    # =====================
    # KPI SECTION
    # =====================

    with gr.Row():

        total_btn = gr.Button("Total Incidents")

        total_output = gr.Textbox(
            label="KPI"
        )

    total_btn.click(
        fn=total_incidents,
        outputs=total_output
    )

    # =====================
    # TABS
    # =====================

    with gr.Tabs():

        # =====================
        # INCIDENT ANALYTICS
        # =====================

        with gr.Tab("Incident Analytics"):

            with gr.Row():

                priority_btn = gr.Button(
                    "Priority Analysis"
                )

                status_btn = gr.Button(
                    "Status Analysis"
                )

            with gr.Row():

                priority_plot = gr.Plot()

                status_plot = gr.Plot()

            priority_btn.click(
                fn=priority_summary,
                outputs=priority_plot
            )

            status_btn.click(
                fn=status_summary,
                outputs=status_plot
            )

        # =====================
        # CATEGORY ANALYTICS
        # =====================

        with gr.Tab("Category Analytics"):

            category_btn = gr.Button(
                "Load Category Analysis"
            )

            category_plot = gr.Plot()

            category_btn.click(
                fn=category_summary,
                outputs=category_plot
            )

        # =====================
        # TREND ANALYTICS
        # =====================

        with gr.Tab("Trend Analytics"):

            trend_btn = gr.Button(
                "Load Monthly Trend"
            )

            trend_plot = gr.Plot()

            trend_btn.click(
                fn=monthly_trend,
                outputs=trend_plot
            )

        # =====================
        # SQL QUERY TAB
        # =====================

        with gr.Tab("SQL Query Runner"):

            query_input = gr.Textbox(
                lines=4,
                label="Enter SQL Query"
            )

            query_btn = gr.Button(
                "Run Query"
            )

            query_output = gr.Dataframe()

            query_btn.click(
                fn=run_query,
                inputs=query_input,
                outputs=query_output
            )

# Launch App
demo.launch()