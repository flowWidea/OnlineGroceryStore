<%@ Page Title="Our Suppliers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Suppliers.aspx.cs" Inherits="Suppliers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="about-hero" data-aos="fade-in">
        <h1><i class="fa-solid fa-handshake"></i> Our Suppliers</h1>
        <p class="hero-sub">Sajilo Kirana works with local farms, distributors, and producers we know and trust - here's where your groceries come from.</p>
    </section>

    <section class="section-block" data-aos="fade-up">
        <div class="supplier-grid">

            <div class="supplier-card" data-aos="fade-up" data-aos-delay="0">
                <img src="https://loremflickr.com/300/200/farm,vegetables" alt="Kathmandu Valley Farms" />
                <h4>Kathmandu Valley Farms</h4>
                <p>A cooperative of smallholder growers supplying our fresh fruits and vegetables daily,
                   harvested within 24 hours of delivery.</p>
            </div>

            <div class="supplier-card" data-aos="fade-up" data-aos-delay="60">
                <img src="https://loremflickr.com/300/200/dairy,farm" alt="Himal Dairy Cooperative" />
                <h4>Himal Dairy Cooperative</h4>
                <p>Family-run dairy farms in the hills supplying our milk, eggs, and yogurt - pasteurized
                   and delivered fresh each morning.</p>
            </div>

            <div class="supplier-card" data-aos="fade-up" data-aos-delay="120">
                <img src="https://loremflickr.com/300/200/bakery,bread" alt="Sunrise Bakehouse" />
                <h4>Sunrise Bakehouse</h4>
                <p>A local bakery baking our bread and buns fresh every day, with no preservatives.</p>
            </div>

            <div class="supplier-card" data-aos="fade-up" data-aos-delay="0">
                <img src="https://loremflickr.com/300/200/butcher,meat" alt="Trusted Butchers Collective" />
                <h4>Trusted Butchers Collective</h4>
                <p>Licensed, inspected meat and poultry suppliers held to strict freshness and hygiene standards.</p>
            </div>

            <div class="supplier-card" data-aos="fade-up" data-aos-delay="60">
                <img src="https://loremflickr.com/300/200/warehouse,distribution" alt="Sajilo Logistics Partners" />
                <h4>Sajilo Logistics Partners</h4>
                <p>Our distribution and delivery partner, getting orders from our storeroom to your door quickly.</p>
            </div>

            <div class="supplier-card" data-aos="fade-up" data-aos-delay="120">
                <img src="https://loremflickr.com/300/200/grocery,warehouse" alt="Everyday Essentials Distributors" />
                <h4>Everyday Essentials Distributors</h4>
                <p>Our source for pantry staples, canned goods, and household cleaning products.</p>
            </div>

        </div>
    </section>

    <section class="section-block" data-aos="fade-up">
        <p class="about-text" style="text-align:center;">
            Interested in becoming a Sajilo Kirana supplier? Reach out through our
            <a href="~/Feedback.aspx" runat="server">Feedback</a> page and our team will get in touch.
        </p>
    </section>

</asp:Content>