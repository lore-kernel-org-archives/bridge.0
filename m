Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126395;
	b=Dh0MgG9aK5hYgsPURmIgiEkaoT/ac7J5QvolhrLEF1OK0JYWLQ/XtrES60MZwsEHU1dg
	 q2Hr42uFPzkbombCXOwX3nfHvRD/IQln8h51+fB2JUQVYNjnL3r+LJPps7RGrj8muJnzl
	 gveI3M06g1oY/nummE5BqXELF9aMPfXSQDFHKDIc8te6cJOXjx9uURUcFBXtBYH04fqsf
	 HcGutN2idyXgQ1fTHMQ/Ase/T1j2zpz5qSn7tXgTgHPoVmd9gvExoZqqcF1CBe101l51r
	 2mbtQ5j7ar4bOu3jGl4g4QMwhdzPme2fA2BU5+CLbdETspIzF8lKyQSQTZD2MMw6Ngg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=83+ol3+b9xLlcWM3WiNVkblMB1pM+p8WpRBplfGze1Y=;
	b=48b5in0BhVEMF/wNWYiQZwpYeVWLQddfKLN3GA1LzSM74z5RxwirvsmdofkhM15gRUM9
	 4OTQYm+EN4Qcc+itM32MyVycuARr2nj1uhipdQZNSlMOFNBuPQQrJaYODr7rGS59oiyL+
	 KhU3CdNy9eAKiAE1IDBWAXBH83RAJ5MH3nHyloJ4CRpUPWpRoHrwCT69vYb7v/7T8bFWD
	 x/33NBZuVCAX8/vg9ze8GsaXP4Bz7fjGCwWdCgng/pZyVgPhXEn1CbevRvRYK+PRQDSTu
	 27nchUH8zjQ2jzHIMp9+BG6Bg4jM/cZedeMaPnB+vauXnCXnnie/JArdIrjZ0qTzrEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OPyoPhIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E43E606A327
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E43E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OPyoPhIq
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 52615200EA6;
	Tue, 01 Dec 2026 12:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=83+ol3+b9xLlcWM3WiNVkblMB1pM+p8WpRBplfGze1Y=;
	b=OPyoPhIqXg/75DFpFFoafI+z7u8FQX9MQWEkd8lbncubXmoNfv3V29mNtwEN4diifCJA+O
	I0jMo41RlvyfRY+4R05pYM2fOfefntZvX22Qd/Q9vTYJaOHx19RiGujzAUnpgQOtiVutK/
	a+11kJ8xtekOjNjnUl2n8vrarbMg3Av+gMHnQ2HMV3YLjSkVPqiAlVEZdrXVmVAV9AreE6
	m2zzZ96w9ZnUYvSc0ITjWI4nYLqx8n0edNxP2+H3WT/AkpuBfPhZXd8QicV9cR8LykH512
	RvlGEv0Xo0Qa33qJ9ZyA97nq5jn4IkZx19ZvM+yiPTs+Rz2kCzuOgZfTJzyxGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=83+ol3+b9xLlcWM3WiNVkblMB1pM+p8WpRBplfGze1Y=;
	b=Qds0ZjQkYetDvAZDT0yvraTrrFWjK6M/RAMRv2z0Rbvmn9+baAmXWkVIWL5cdfPi8vqy8D
	uzxyeOQ+7AaQdvwrbsRD8uRIcmEGsXCHOaRpp3XqCvMDUqfQrnw0ahYgWR9gHFlaNDeCzc
	4UE5kh2IKmo4IluIczc9TBNIETMONYeXmEvyG/9JNLfrTv5vUWDFTnFDMvPqUoaVNKMhPq
	/8L+ea2iII//eZe76yzIxwVLaTj0qkvnWEq2zZM6U7ye9cNHuFlm0SLD+PPxovRQSuD3gP
	BcVp7UWBoldoZ9VfUmLTAYQfUSEKOwb7i+0SlJo11YDDGIjv0Xc2Nbz8XjfE3A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126388; a=rsa-sha256;
	cv=none;
	b=Y02VqkVAOiJo3WxCK/VNbOZ1FCnDAy3/ZDFKzYLBIp9stQyhAVO3fPiNLsNUsvSdriVzYB
	khBulILQOpp75oXsVhO0JyqAVMma2VZ4c5DtybbjTf0akSp0UCbgR8UGfPx6m+i5PTGMfX
	pv66btpSuxyLRa3aP/RIEfJGE4zg2zbxTY/fSY5a6hbnHtdK60tgcLtEyIzOnoUs4leUh7
	ouUDP62Bf4Dk1GAu3yqj/E9d+yyioO6icvB8x91+8LrL9rcFQ8wW6nXFVmEfK8wI556CNP
	RYVCbjIeG5DwgPrvGlNpx3pH7mmvgVSrEltVnPEl9ieO7Rb26FoRRyPgWgGRug==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 372A9380AC7; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 12:59:45 +0100
Subject: [PATCH net-next v2 2/7] net: dsa: tag_mxl862xx: use
 dsa_link_local_offload_fwd_mark()
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-ksz-stp-link-local-v2-2-5dd1201d67c6@pengutronix.de>
References: <20261201-ksz-stp-link-local-v2-0-5dd1201d67c6@pengutronix.de>
In-Reply-To: <20261201-ksz-stp-link-local-v2-0-5dd1201d67c6@pengutronix.de>
To: Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Daniel Golle <daniel@makrotopia.org>
Cc: Simon Horman <horms@kernel.org>, 
 Florian Fainelli <f.fainelli@gmail.com>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
 netdev@vger.kernel.org, bridge@lists.linux.dev, kernel@pengutronix.de, 
 Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Use the common helper instead of the open-coded check. No change in
behaviour.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2 (Andrew).
---
 net/dsa/tag_mxl862xx.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/dsa/tag_mxl862xx.c b/net/dsa/tag_mxl862xx.c
index 87b80ddf094632fd2842be9ef63daa277fd5596c..163b160ef19d7448eaefa601b267b5f0dddf1fe9 100644
--- a/net/dsa/tag_mxl862xx.c
+++ b/net/dsa/tag_mxl862xx.c
@@ -89,8 +89,7 @@ static struct sk_buff *mxl862_tag_rcv(struct sk_buff *skb,
 		return NULL;
 	}
 
-	if (likely(!is_link_local_ether_addr(eth_hdr(skb)->h_dest)))
-		dsa_default_offload_fwd_mark(skb);
+	dsa_link_local_offload_fwd_mark(skb, DSA_LINK_LOCAL_ALL);
 
 	/* remove the MxL862xx special tag between the MAC addresses and the
 	 * current ethertype field.

-- 
2.47.3

