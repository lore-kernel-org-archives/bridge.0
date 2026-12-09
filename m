Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796817068;
	b=EIuYNVASmHoZiIwfyxFWR46cKc3yLFbrxuGeA+iMlmKcwylbtVQZXYTYLWgK20B63/eA
	 Vj3UPhIXe/lsAF3P3mHOWj7UDFeffWGiTZ4j3hP7Pm1+tdjx4UyzpAnVujTxTJZDD5du1
	 NQqfsH7fWDS0+PUGZD9BU3a7oza9TWLGTywjOeQRgqlCpEEvVwxORyHeivGFofSKMu8AG
	 pEXRMydjDYpS95b6TB7s+mkx0ebDinLzw+CGW+6s5foUYn6wRMYIWAdWTMpAUqckPQiWS
	 XoRzNwMg09h0yR/aSl1RycleqUt37AteYL2PP/PDHyBlj59AweCwxv82US7XBM1TfGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817068;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CSgl6iHxBtAUygIAS1Qt25EpQbzGyIHGtf37/o2XV8Q=;
	b=esRE+d+zp03V27zwA1H8QnX2Cck0PPrUGpDP1dIaeFm4Wzvw7XbzXocCx9qiH22nNWlv
	 jCVQFZ6iwknSYMYkXGnRx6YOu2iAxFgFOHy/AbNtoPd1H19FafPMZnz6dCpJ7kHRoXoyu
	 Spe5UF0lITrho1etdtM2L6f5kYxlX7H2pTTISa0SZBW1IAT67l8h2MXW89kNJqm81fh0C
	 3Jyn3JNpFBz6RkX2ID5Ewy72Hpkik6HdwI7YGpFR/unazHK+qIcpe4yEcQnugKT3Hxpm0
	 A6d78aTeVYpotr/onM5qTIucxnR4ehPXFM+HUryed5i1D1aolMZr5WPOPVfCp6/QCJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XTXMamPo;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE6B606A338
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 11:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE6B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XTXMamPo
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 08A1E205B83;
	Wed, 09 Dec 2026 12:51:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796817065;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CSgl6iHxBtAUygIAS1Qt25EpQbzGyIHGtf37/o2XV8Q=;
	b=XTXMamPoFDriP9qrtGZTpmg6BdSLlO5e7EVn/Nahf1cyTWEpW+PzeVngKTW6yXRwDRWbPt
	F0maLKjGXtr4v5GB73nHZl7PTkcJE0XtVLPZj+4muKtQ3SI/Qou8RCIuHvDWwfQYgVIilX
	yaf/VcTyNm8ckU9Fyv/yU59FAshbw3Tfz4u+Vat8xGTsP/U3M0UUO0pUzftD779DPvMINC
	ESVSn+kX3x0Tiy3qSLONtXJVw4lFFQTQqsUOkmt+7hAgYmbT9rOTmhXMBkcUikWRm0e2tC
	8SJRclTxV+N9Q0l4aRsKz1DMrN8DbwwprwsZSzw/BIM/d7Vczi7sOtLGAvbV4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796817065;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CSgl6iHxBtAUygIAS1Qt25EpQbzGyIHGtf37/o2XV8Q=;
	b=JmoAoRmiSoyFxCEceiBkafSzRXLQ8yVb4XoIYtBaaapLLQOqy08QO51+y+GSUksqb9pQ8n
	sIkfM/F1rMYMDzEYqxqNMXNoTzEftGEDox1RT2T9DcAIwG1q9cD0ihlPiFhRpCSvxiRx8W
	raUw8kXF5Kqa0Cd+k4pO4ZAirFNVQhLPk/Ml1V9lUPggXRsGlePeZI9IwuM7uolyasKebt
	0g0g93vOZQxz5MMMq9CuTAIAik76SSIOXarZNnzHlDZdmXH9LdTmr3vWGJqcSm6KlQLoGg
	6QPt3WvcvKeWuCRt0ABBKVw3R7OUp9BsWdhInCPpSZ+OuiOmxnw0M/7d1vt07A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796817065; a=rsa-sha256;
	cv=none;
	b=KuIgGd/MnVsCh/ocXr2zxY3wmtTaj2OxEFs+YsVm53bUDHImJ5vbO3hgytK00ecJDKm3Q6
	hNdSToBidPqUuo8Dm4/tEYC3Ir3JtIYDec6JkkC2Ax+bDpwysyXGDLDNYZ/XidBFB5RvHF
	GdQqqjYxbU+hiJdRmRPkDHdRRYhkvSWkD9QJlrRGaMarC9rxW2uV4r8nr2wjL0OfnUqM6d
	d6Z/CFlkCOkXc5OrqbyUQEHURmHN8cwspnPRW6UZZaLutMcuNTqL/FKFyyPieoV2uwBGyC
	DVK/EFiMwTU64anqTywS699cd98XfJ7HgsDru66Gxj3rjApn1kgquIU8CDOuHA==
Date: Wed, 9 Dec 2026 12:51:04 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de, 
	woojung.huh@microchip.com, andrew@lunn.ch, willemb@google.com, f.fainelli@gmail.com, 
	kernel@pengutronix.de, idosch@nvidia.com, razor@blackwall.org, daniel@makrotopia.org, 
	bridge@lists.linux.dev, UNGLinuxDriver@microchip.com, edumazet@kernel.org, 
	horms@kernel.org, netdev@vger.kernel.org, kuba@kernel.org, olteanv@gmail.com, 
	davem@davemloft.net
Subject: Re: [PATCH net-next v2 5/7] net: dsa: microchip: ksz9477: do not
 learn addresses on the CPU port
Message-ID: <20261209-falcon-of-uncanny-resistance-ef5e41-mkl@pengutronix.de>
References: <20261201-ksz-stp-link-local-v2-5-5dd1201d67c6@pengutronix.de>
 <179638565405.3146.5813472222670938710@kernel.org>
 <93ed92ea-e840-45fd-9006-5d71c4c70e1d@redhat.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rkjfwfmsvv24lqj2"
Content-Disposition: inline
In-Reply-To: <93ed92ea-e840-45fd-9006-5d71c4c70e1d@redhat.com>


--rkjfwfmsvv24lqj2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next v2 5/7] net: dsa: microchip: ksz9477: do not
 learn addresses on the CPU port
MIME-Version: 1.0

On 09.12.2026 12:14:37, Paolo Abeni wrote:
> On 12/4/26 13:00, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 4 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 3
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] This patch adds a new refusal path to ksz9477_hsr_join()
> >    (drivers/net/dsa/microchip/ksz9477.c:1959-1965).
> The above looks like material for a follow-up to me, not blocking
> this series.
>
> @Oleksij: please note that you are expected to handle/reply to
> sashiko nipa comments.

FYI: Oleksij already left the office for End-of-Year vacation :)

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--rkjfwfmsvv24lqj2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxlApgAKCRDMOmT6rpmt
0uO6APsHEC5p+SHhHX9cjdUBUkmkTLmKJ1Z+hURGwJJ8nCP3pAD/V3IYeKLwTXzP
HQmNwlu8DCibxI8lkZJ3FqCtm2V+7Q4=
=X6WD
-----END PGP SIGNATURE-----

--rkjfwfmsvv24lqj2--
