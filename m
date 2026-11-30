Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018052;
	b=nfFzyAWStIWhJ/3mp1ZVJ1tTBT9QJVQisLA9IFY+DDQD9yaiaMQL8BQe+uygBxeTMCij
	 fDjI0SFubia4bumLFrarYXUUgDkv2ZBgLoovHdsFIqBwu0IqGyL+c/zJt163rZySzaoSi
	 B8lE7N3SMQ+tpmLc1JVnZ7m/HtJwlsBwKLBbN7NG564NaRIB5wrO9BA38j8sgf8JruL3x
	 qmGfjEo65P9CE9OZ8J4Ke7BEmebeo/q6TVC3TUSlfW0/515Ug4C2SPJ1LAVwLBwNvdUGC
	 oglPz3hH7Rbssyihd7psFGNAySjPSMiESnSrIG4XZrfY60xxy2QwvAIqIHLV1Ex8g4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y0Y88GUow1cGPRL+l+wrKRTNRn0cnfIHtd7fzz6jEgk=;
	b=yfBmkq7voPNDQmTaevJ5c0lVFiyTxkIeP/OAAhUFOaPI4kWpp4Xz5uI8+LYLC8D/RKby
	 f0GJ+/OliT8z/u6u7mX9y2mqJpKZE56ic41T+RvNKnc/sGWsHKHIX5Tawch0YPupNz5Lc
	 BQSCw4H92xZJeGCAoM58Bfun5reGxhbqoU9WCDaZqEdvB6+4aYNmc27bEIovj3b2IRhZ4
	 fUib1vi+sLCmsKfCZs3ZVJjNkeitf86wHuKyUzrJUOwrr/pXICpnoHJ6P38Vne11Pz7YM
	 DSenHzjmpB249ObjyoXC7/68Nndg+CALqebTWElHGB9fMGgo4KdSxdUqp15KG2luniA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="BQe4X/9w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7245606A325
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 05:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7245606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BQe4X/9w
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5BDA1200FED;
	Mon, 30 Nov 2026 06:54:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796018049;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=y0Y88GUow1cGPRL+l+wrKRTNRn0cnfIHtd7fzz6jEgk=;
	b=BQe4X/9wrJ+iXB/xGhEOe/odS5qgoGxV0Rlm73CeeMqJe26dmGucnPl4CPQ7NiqDfJKki4
	M9acg4SBN3FXc8jjzTMgG2xQiYYPV6KxihXb8ErUMYT89ckYzGiL4mlX2U6ndRM9APEwei
	KzbScJwzdYXIfjWOuuGfESgZbV6M403z7kZ0wYINB58rvpm/MTwVcbP9M6hAO+KSS581YY
	H0dDdh8tGLh6xFdlLG9MaWnms1NPWahyGA6KvrdPcyzzGTKLPgdFk1jX4bVuSM3LGlkMYP
	tfYpbCxCsevNg9NiXdUNKOlUlK/C6ZlGAPibKpgboLdzsODSZa0vQt+gqdmhzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796018049;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=y0Y88GUow1cGPRL+l+wrKRTNRn0cnfIHtd7fzz6jEgk=;
	b=Xg7P5zmAZlLNwLC/P5md0E0udHDlOQVzC4mMDwu8BHBjjvoHqJluJosznCQ5qXcqeqh3e3
	7goivt9N56qbfS7lfLXETNy/rGqeSSLLm3V5k2MRa7x0TONVSaBMdiHp4YxBM2RAgj66iI
	azzE5AYdl9be9AiUrtlT3YagQWbkoiFBUJBnOVrLD3d9BRdWEwidDTYuZw3BYn3T7TNsmk
	keZLoCQo/w3O8UK0rBz9m/VGGQcFr9MjyJyCxDvKAoWYNjBOZmjHuslWR5rlMNO6UXAXuJ
	OlBPA2XL1+6m1nPYoiGT/LtuKr7GiJnOrvbxF07GUw+5RvszU6NjOUNkvYiQag==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796018049; a=rsa-sha256;
	cv=none;
	b=PVh2cDiFC4WgDXdiVIe6JidEaABpGfeAPUBN6yNPFPiwdMZoZR9egeTrux7aYcI+Rf9Bbd
	lI0r1TsuCWFCJstyOlDCngeJQjNNEjeK5E64lvcs3OWLyv29SeL6JouXvxWAHv8z4+BtJC
	5iCIdRorQhuMAVgEw9AH12kOt0/aKii1gtVepGYhArvMIYdXwYd6NWbvGfMJT5maGkSg1i
	nwHqkpdO1pampv1VsPtoZEs5fl8uD1O0Ij4VoEh3fyni+CmgfwfzmSbosgPjunFhasS6uV
	ZcpVSXef+EId4F3jyF38ta+OMmH5nKohOa5XbWkfuxxXdakqE3J41sGfGWFzMw==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 349AC1BF65C; Mon, 30 Nov 2026 06:54:09 +0100 (CET)
Date: Mon, 30 Nov 2026 06:54:09 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org,
	bridge@lists.linux.dev, kernel@pengutronix.de
Subject: Re: [PATCH net-next 1/5] net: dsa: tag_ksz: do not mark trapped
 link-local frames as forwarded
Message-ID: <aw0PgQEZy5Q8NVhT@pengutronix.de>
References: <20261126-ksz-stp-link-local-v1-0-39aed15f6271@pengutronix.de>
 <20261126-ksz-stp-link-local-v1-1-39aed15f6271@pengutronix.de>
 <f2bf2333-8cbe-45d7-ae63-1cb0a15f9eb4@lunn.ch>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <f2bf2333-8cbe-45d7-ae63-1cb0a15f9eb4@lunn.ch>

On Thu, Nov 26, 2026 at 03:47:30PM +0100, Andrew Lunn wrote:
> > +	/* The switch driver reports which link-local groups the switch sends
> > +	 * to the CPU only. The switch did not forward frames to these groups,
> > +	 * so do not mark them, and let the bridge apply its own rules
> > +	 * (group_fwd_mask, STP state).
> > +	 */
> > +	if (!ksz_link_local_trapped(skb->dev, eth_hdr(skb)->h_dest))
> > +		dsa_default_offload_fwd_mark(skb);
>
> There is a bit of a common pattern in tag drivers:
>
>         if (likely(!is_link_local_ether_addr(eth_hdr(skb)->h_dest)))
>                 dsa_default_offload_fwd_mark(skb);
>
> Your variant is more specific, but does it need to be?

Yes. The KSZ8873 and the KSZ9893 use the same tag protocol, but they handle the
link-local groups differently. I measured it on both, with this series applied,
by dropping the bridge's software copies at the egress port and counting what
still left the switch:

  group                 KSZ9893 (traps)     KSZ8873
  01:80:C2:00:00:00     CPU only            CPU only
  01:80:C2:00:00:02-0F  CPU only            forwarded by the switch,
                                            and a copy to the CPU

With is_link_local_ether_addr() alone, the KSZ8873 frames to :02..:0F
would be forwarded twice whenever group_fwd_mask lets the bridge
forward them: once by the switch, once by the bridge. On the KSZ9893
the generic check would work, because the driver traps all these
groups.

I left the KSZ8 switches out of this series on purpose: their bitmap
stays empty, so their frames are marked as before. The KSZ8873 cannot
easily be changed to trap the other groups: each trapped group needs
an entry in the static MAC table, which has only 8 entries, and one of
them is already used for the STP trap. Leaving :00 unmarked on the
KSZ8873 would open other problems: the CPU port would then have to
stop learning, and every address behind it would need one of the same
8 static entries.

> Should we consider adding a variant of dsa_default_offload_fwd_mark()
> which combines this into one? And then change the tag drivers to use
> it?

Yes, something like this?

void dsa_link_local_offload_fwd_mark(struct sk_buff *skb, u16 trapped);

It marks the frame unless it goes to a link-local group whose bit is
set in trapped. tag_brcm.c and tag_mxl862xx.c would pass 0xffff,
tag_ksz.c the bitmap from the switch driver. Should I add it?

Oleksij
