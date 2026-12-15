Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302247;
	b=XjuvBjr8kty2fhrqLVsPMKkfGMzrjPqXMTKM/DDrVD2aon+LU+yo0PJTVxSo5eQAe+dQ
	 kaTM+UJmazju1dJ9RVFMu+mCGK4R4Z6O4+jXtkOV6r0v8mKY0pMafusp9y0rfcHFZpOCV
	 yP6cyh5Ib+31tBWm1boNjMd5+Hol2eW3P9BXPxpQuW8hnTee4CeRXx3ZTrVf1OZ5W0bdH
	 Ku8ATvU5k4wfmHs7am5COOdH/ery9C1itn5AoI2B/M9OBOKIeVadlWUumfW0IAJYKkDgQ
	 E7b+RUzesjEN9hf65iWab7iS1c5VAqHCOSfeFjRmJTcE/8blj5ijId5q0ZdMUKQUnRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z7Jp4PSqFt0Nuad40e93m7zr+tND4mrjgirRyetJIO4=;
	b=Ju4G1eQm5sjWWRQzNDqIDpsJ+j6LEJ2zvyJ0INlj5Ff7T67twKUT3vwladqVBemqx+Rt
	 daF3hBn256vq2XhUoY47IupRHM3E6srRNClqNok3hbW/jsJGrmvkUJ3XTD4Gu+Yl95xcI
	 hdnIM68Hz5k7/ZgY6Y+toBJOQzOCK9lzAPYOlHwrbPinzt5nLWE5IckYTrxh4cdFqs7pb
	 shFx+hKH9vJnsRKGgu6Fud7yFbighecJOEZdttHRlucVF0mUfK6OoDmDTMu+d8iuGWi2j
	 4UWYConAGHlxT+sppkrAveGYd4oWBuuYd417wjiIFDF6NBRcb6W5DXmB07vesKjugIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtoumeiH;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E75606A321
	for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 02:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E75606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtoumeiH
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f2fafeaso43421685a.2
        for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 18:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797302246; x=1797907046; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z7Jp4PSqFt0Nuad40e93m7zr+tND4mrjgirRyetJIO4=;
        b=WtoumeiHsoPjpBE2eThuz1pPORS8wc+yOwCzLESui2TIPCjblkB4wSxFkkAZpIBfJt
         ys0CR7s6DZ9W9dFq27EKnrTZkLk7XY3k+aKaUahJNeuiLpNb9aOy8YFo8w6Aj/PgrDOJ
         s04hFLWmRfhua1tdV123Cp17hucVhkU/smitXBsnVCSeW5a7XyprEelzl2fjeGhOdnpP
         u85kr/5oSa/x7Z+NvV+XjiV9eABNw/CreMK8Vi7uHHdbnQyWurHDkLa0Oyk380Rb3edS
         LN1n5vOBS3uTze9StD9y2OKhVORxhBhKW8wY4gn66GO4POJBqmU8ZaVtwDTrpykrgD0g
         gdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302246; x=1797907046;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7Jp4PSqFt0Nuad40e93m7zr+tND4mrjgirRyetJIO4=;
        b=pdjew+177yL+22Y4yT0RfPGZlBBpYSU63e7sYHieTv6VTfCO/SRO9Coyce325hbgHg
         mbpDuw+T2mC7EdMnQUXts8TZrPjxLDr3ClUXEf+ndvy2nxRDRSRlR37kBAWZWj2CakBa
         Y6xQwZBTBKprJeApu+ZpXk4mNR6pACPUn/PwnI0dTurKWmSd1t2ch3HzQbZhzZgS5zQr
         3fXWfmdU9xCPh6JYqt4AVKxN5nZE3KIEr5wgU/Ol6rB/MIrkdI8sHRQRz/YMpI4dRhtG
         7+KUR+PzpMjN/6cts4tpD4j3BxUIxjEGNjyYBeY5KiC1eqJ61kjtoc/toZPM8ZNQlrxe
         Wu8g==
X-Forwarded-Encrypted: i=1; AL+hErGDH5ODqxSyV8xYAQMTyOm3MvT5Sn5PEvqzvQmpO/9PKo5p3ZZP1fafWX/Y5p8a9L67mibWtyI=@lists.linux.dev
X-Gm-Message-State: APuU4Z/m4GF1Rto6tTHEcBwp7uki8FdWFo5qR4lB5Pse9HCWhhjoALft
	hn6SxhRJ/ob6ToSpigJdzKP1eWR7XWEJQJi0gxx2/OwcUl+KDGub/KLssFrPjFIIWdDNO3QKe2y
	OA7u8OwNTXw==
X-Received: from qknos3.prod.google.com ([2002:a05:620a:8103:b0:94a:d366:d955])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a7d5:10b0:94c:9193:af25
 with SMTP id af79cd13be357-94cae9ed85emr108877785a.24.1797302246098; Mon, 14
 Dec 2026 18:37:26 -0800 (PST)
Date: Mon, 14 Dec 2026 21:37:25 -0500
In-Reply-To: <179686241175.3148.9713262205629675693@kernel.org>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261206092438.95580-4-julius@bairaktaris.de> <179686241175.3148.9713262205629675693@kernel.org>
Message-ID: <willemb.1cd99436bd20c@google.com>
Subject: Re: [PATCH net v4 3/3] net: dsa: forward a marked frame only while
 its port is in a bridge
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org, 
	bridge@lists.linux.dev, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	razor@blackwall.org, idosch@nvidia.com, alvin.sipraga@analog.com, 
	f.fainelli@gmail.com, tobias@waldekranz.com, linusw@kernel.org, 
	paweldembicki@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] On some mv88e6xxx topologies, this patch stops the host's
>   flooded bridge traffic (broadcast, multicast, unknown unicast) from=E2=
=80=A6
>=20
> --
>=20
> net: dsa: forward a marked frame only while its port is in a bridge
>=20
> This patch changes three taggers: tag_dsa, tag_sja1105 and
> tag_vsc73xx_8021q. Each now reads dp->bridge once and builds a
> bridge-domain forwarding tag only when the skb carries offload_fwd_mark
> and the port is in a bridge with a non-zero number. The check is done by =
a
> new helper, dsa_xmit_fwd_offload(). Otherwise the frame takes the unmarke=
d
> path to the port the stack chose.
>=20
> Link: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairakt=
aris.de/ [1]
>=20
> > diff --git a/net/dsa/tag.h b/net/dsa/tag.h
> > index 0e1be1da4537e..b092c5605bdf8 100644
> > --- a/net/dsa/tag.h
> > +++ b/net/dsa/tag.h
> > @@ -241,6 +241,22 @@ static inline void dsa_default_offload_fwd_mark(st=
ruct sk_buff *skb)
> >  	skb->offload_fwd_mark =3D !!READ_ONCE(dp->bridge);
> >  }
> > =20
> > +/* Whether the switch is to forward @skb on behalf of @bridge, the bri=
dge of
> > + * the user port as the tagger read it, once: only when the frame is m=
arked
> > + * and the port is in a bridge that has a number. Besides the bridge's=
 mark for
> > + * TX forwarding offload, the frame can carry one set before its port =
left the
> > + * bridge, or one set on reception and kept by a redirect. A frame tha=
t is not
> > + * forwarded on behalf of the bridge goes to the port the stack chose.=
 This
> > + * does not cover a driver that grants TX forwarding offload for a bri=
dge
> > + * without a number: the bridge sends one marked copy for all of the t=
ree's
> > + * ports in that bridge, and it reaches only this port.
> > + */
> > +static inline bool dsa_xmit_fwd_offload(const struct sk_buff *skb,
> > +					const struct dsa_bridge *bridge)
> > +{
> > +	return skb->offload_fwd_mark && bridge && bridge->num;
> > +}
>=20
> [Severity: Medium]
> On some mv88e6xxx topologies, can this new bridge->num check stop the
> host's flooded traffic from reaching all but one port of a bridge?
>=20
> mv88e6xxx_port_bridge_join() still grants TX forwarding offload whenever
> the chip has a PVT. It does not look at bridge.num:
>=20
> drivers/net/dsa/mv88e6xxx/chip.c:mv88e6xxx_port_bridge_join() {
>     ...
> 	if (mv88e6xxx_has_pvt(chip)) {
> 		err =3D mv88e6xxx_map_virtual_bridge_to_pvt(ds, bridge.num);
> 		if (err)
> 			goto unlock;
>=20
> 		*tx_fwd_offload =3D true;
> 	}
>     ...
> }
>=20
> dsa_port_bridge_join() then passes the grant to the bridge without
> checking dp->bridge->num:
>=20
> 	dp->bridge->tx_fwd_offload =3D info.tx_fwd_offload;
>=20
> There are two cases where bridge->num is 0 while offload is granted:
>=20
> - last_switch =3D=3D 31. Here mv88e6xxx_setup() computes
>   ds->max_num_bridges =3D MV88E6XXX_MAX_PVT_SWITCHES - last_switch - 1,
>   which is 0, so dsa_bridge_num_get() returns 0.
>=20
> - A tree that mixes chips with and without a PVT, where the bridge was
>   first created from a chip without one. dsa_port_bridge_create() reuses
>   the existing dsa_bridge for later joiners. Its rejection check only run=
s
>   when the bridge is created:
>=20
> 	if (ds->max_num_bridges && !bridge->num) {
>=20
> When offload is granted, the bridge sends one marked skb per hardware
> domain and does not clone it for the other ports in that domain. All
> ports of a DSA tree share one domain.
>=20
> With this patch, dsa_xmit_fwd_offload() returns false for that skb, so
> dsa_xmit_ll() takes the unmarked branch:
>=20
> 	} else {
> 		cmd =3D DSA_CMD_FROM_CPU;
> 		tag_dev =3D dp->ds->index;
> 		tag_port =3D dp->index;
> 	}
>=20
> The single copy then goes only to the port the bridge picked. Would the
> other ports of the bridge stop getting the host's broadcast, multicast
> and unknown unicast frames, such as ARP requests and IPv6 ND?
>=20
> The old FORWARD tag for bridge 0 did not always reach the bridge's ports.
> mv88e6xxx_map_virtual_bridge_to_pvt(ds, 0) rewrites the PVT entry for
> source (last_switch, port 0). mv88e6xxx_port_vlan() builds that entry fro=
m
> the role of physical port 0 on the last switch, not from the bridge.
>=20
> Even so, the old path did flood the bridge's ports in some
> configurations, such as port 0 being a CPU or DSA port, or port 0 being i=
n
> the same bridge. In those setups this change turns working delivery into
> delivery to a single port.
>=20
> The commit message says:
>=20
>     A grant of TX forwarding offload for a bridge without a number is a
>     driver matter outside what this change covers.
>=20
> This patch carries Fixes: tags and is likely to be backported. Could the
> companion change be part of the same series? It would grant TX forwarding
> offload only when bridge.num !=3D 0, either in mv88e6xxx_port_bridge_join=
()
> or in dsa_port_bridge_join().

Please respond to this Sashiko finding.

> The bridge would then send one copy per port, and the new FROM_CPU path
> delivers each copy to its port.
