<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="about-hero" data-aos="fade-in">
        <h1><i class="fa-solid fa-basket-shopping"></i> About Sajilo Kirana</h1>
        <p class="hero-sub">Ghar bhitrai taja kirana - fresh groceries, the easy way, from a store that knows your neighborhood.</p>
    </section>

    <section class="section-block" data-aos="fade-up">
        <h2 class="section-title">Who We Are</h2>
        <p class="about-text">
            Sajilo Kirana started as a single neighborhood grocery counter with one simple promise:
            fresh, fairly priced essentials, without the hassle. Today, that same promise lives online -
            we've kept the local relationships with growers and suppliers, and simply made ordering easier.
            When you shop with us, your order is still picked, checked, and packed by people who live in
            your community, not a faceless warehouse.
        </p>
    </section>

    <section class="section-block" data-aos="fade-up">
        <h2 class="section-title">Our Mission</h2>
        <div class="about-grid">
            <div class="about-card" data-aos="fade-up" data-aos-delay="0">
                <i class="fa-solid fa-seedling"></i>
                <h4>Freshness First</h4>
                <p>We restock often and work directly with local farms so produce reaches you at its best.</p>
            </div>
            <div class="about-card" data-aos="fade-up" data-aos-delay="60">
                <i class="fa-solid fa-hand-holding-heart"></i>
                <h4>Community Trust</h4>
                <p>Fair prices, honest descriptions, and real people behind every order - not just an algorithm.</p>
            </div>
            <div class="about-card" data-aos="fade-up" data-aos-delay="120">
                <i class="fa-solid fa-truck-fast"></i>
                <h4>Sajilo (Easy) Delivery</h4>
                <p>Ordering should be simple. Browse, add to cart, and check out - Ghar bhitrai, right to your door.</p>
            </div>
        </div>
    </section>

    <section class="section-block" data-aos="fade-up">
        <h2 class="section-title">Why Shop With Us</h2>
        <ul class="about-list">
            <li><i class="fa-solid fa-check"></i> Real product photos and honest stock levels - no surprises at checkout.</li>
            <li><i class="fa-solid fa-check"></i> Locally sourced produce, meat, and pantry staples wherever possible.</li>
            <li><i class="fa-solid fa-check"></i> Simple, secure checkout with eSewa.</li>
            <li><i class="fa-solid fa-check"></i> A real feedback loop - we read and reply to every review.</li>
        </ul>
    </section>

</asp:Content>