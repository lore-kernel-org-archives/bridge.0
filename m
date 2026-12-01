Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126395;
	b=nPYz7ZiCxVzpZAKB5gF6NSPZ4mBpYZTI9+mJ4b2A9qCkarAIe59XITNS2BD7a8Ydbh+l
	 VmdBUYA7L4iXLiGODc1hIPfbje30ueQSC+7uCH1qxLgsFD9V08hCUQLLH/mLNSpmgQgVI
	 aIjeBdR4o+A+NlvMxt+lbSqEYzXl9plPW4AXFS5XJ2+xnnVAyHkXAKJuQHFdg3uGoJDKy
	 UI7N2syPDhkSr7FPnEaeaYayaVSld2pw/FIcJdfNUzEzROGCu+EuFbn+c8/gJpjujygvu
	 w2J1qG2ZjXMQLlAU8gU5gjFrB/WpkLaR3KfQ37IET8XHRe2HSaaQQZV/QX3Lp4AajSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=my4qjkuJYc6Mkld3cALgWnLQPSpRbfiRtaEj3DRGJ/c=;
	b=OrZpi/ZNoRYjGTzSrPNC7xvmgFHielH54Bv3n5Ef5AbibfV8cY3cwahb+uqMXKbJc8xs
	 MBesUBsVjrk19sNrshyteEsULSDwXogCiKlGn1suKr8Dq284YQeKcEMkt2QJFnYYLIq7u
	 NRExo2Lzx7m8JNzBDxivX6BOSZwuQGnZZs0774n00pczhq+Y6V8LYfzOpZEJ/anUeZtrE
	 t9vc3SEe5Xx6UdP4x4HvAMc8WQ8SSRoF9vooa+rHcaHNzrg8uJHuilDmUqDbzX8IB7Xk3
	 QimG7YAklUPjX9rB4EEMflmQU69+hBi0FjLWL0YFDC/+6rWba3uBNKRZ00ddhVcWhdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=API5LFZp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E58F606A329
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E58F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=API5LFZp
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4EB9D200883;
	Tue, 01 Dec 2026 12:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=my4qjkuJYc6Mkld3cALgWnLQPSpRbfiRtaEj3DRGJ/c=;
	b=API5LFZpz5leKaU8Ckf5S1xnx0Q32xhF0zsT0CB/s7TH9ugMRh2KD8lHJJNHe0HaCGY+iT
	PY6kRkZe2akRH98mcXRgMEt51/mz5ny8j5TURiuIB8/uYjzlgX9sRl2NHVpIA0w+4zP1Pl
	3pNLgKiE9tFZ4H7Uw7oR6BGScXt7femRG6cXPQn4Ndn+w8HQzABInm3LYKPaWjmMRPKeUj
	HzJkBTd7VEOFfAKXSdOMfJcOxEdEl2uHp5r8obU/1GbG7VgP6lkP4NqD+PMK6okFY7sBgO
	6eyu5sqeF8sa/ptZfgcg7HgdQt+cWVf47MmpF3auwVDhrrt0/Q0kxOIYNmIcvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=my4qjkuJYc6Mkld3cALgWnLQPSpRbfiRtaEj3DRGJ/c=;
	b=YnpTnp/JRExooErEopL9wk3e6VK0EHKKNwkjNsuAfRb3XMQpKVTCQuOo4Gh2gZfkx0QN8d
	lpg4tPj8zGbTyGJqYRRttEJ5G66nWdrofdg+hHhnwcu+1GnOvXEDoqcsAIkD+DYFAdN1+e
	DTb7lg1Y4Z7w+7eAsLTfc4XKpPRqAf7Vs5nyaPNptOpDVWkmslbitJBLKFyAEVRg8vvi3t
	ZGsn6MwAMp/L8AqpUmH2oxAeAg4flqjUV8o+CAMKTQpXF9Hghc1uJXd16U4DMzDAMBTBgP
	c9aBWRNyvDVjfAe7/KdNjuDEY75TY6yxLjt59tlbIEkuLBLnRoaeAU8Q+5F4hA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126388; a=rsa-sha256;
	cv=none;
	b=bD0q2DeEWFiis3m1Ahlh5CWiuNb8u1vcnB6KCPhzfZaGJO6pbiCA9IqQzCZyolDdMxCHJ1
	JCAXeOO3miHQ1E/mQ9XlynAj/PRgJtxZ/C9kcb/mYZbgo0CMEIEKGufRY9deOO1hAWy7ix
	C3VGse9M7NoXamgEENqv41iSudccWoV5LBbmN/wgr2w99V0HE+363uN9RVhZFmxZg6hWBU
	YNdyBt6tA9ngMnZ11JbBYZwFq6mtgUbpnzXKRVHr4iMhARGuDlTh5lWeuWRwVg6C6Dm5n0
	I4BkNlMfTu+gLY1WgV0tf3bnUtSq/ei16I+BfpLQB+UBC0YEtYMlev498PrGCw==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 35AF838045F; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 12:59:44 +0100
Subject: [PATCH net-next v2 1/7] net: dsa: add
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
Message-Id: <20261201-ksz-stp-link-local-v2-1-5dd1201d67c6@pengutronix.de>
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

Add a helper that marks a received frame like
dsa_default_offload_fwd_mark(), except for link-local frames that the
switch traps to the CPU.

Some switches trap all link-local groups (01:80:C2:00:00:00 to :0F),
others only some of them. The tagger must not mark a trapped frame, so
that the bridge decides whether to forward it. tag_mxl862xx.c
open-codes this check for all groups; tag_ksz.c needs it for a set of
groups that depends on the switch.

Suggested-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2 (Andrew).
---
 net/dsa/tag.h | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/dsa/tag.h b/net/dsa/tag.h
index cf52283fe9df47685a2c8b605f42727691439830..d3a55438fc7a78b689f1a68c6dd9a7c22a3cbea4 100644
--- a/net/dsa/tag.h
+++ b/net/dsa/tag.h
@@ -241,6 +241,31 @@ static inline void dsa_default_offload_fwd_mark(struct sk_buff *skb)
 	skb->offload_fwd_mark = !!(dp->bridge);
 }
 
+/* All link-local groups, 01:80:C2:00:00:00 to :0F */
+#define DSA_LINK_LOCAL_ALL	GENMASK(15, 0)
+
+/**
+ * dsa_link_local_offload_fwd_mark - mark a frame unless the switch trapped it
+ * @skb: received frame
+ * @trapped: link-local groups that the switch traps to the CPU, bit N for
+ *	     01:80:C2:00:00:0N
+ *
+ * Like dsa_default_offload_fwd_mark(), but leave frames to the groups in
+ * @trapped unmarked. The switch did not forward them, so the bridge decides.
+ */
+static inline void dsa_link_local_offload_fwd_mark(struct sk_buff *skb,
+						   u16 trapped)
+{
+	const u8 *addr = eth_hdr(skb)->h_dest;
+
+	/* is_link_local_ether_addr() limits addr[5] to 0x00..0x0f */
+	if (unlikely(is_link_local_ether_addr(addr)) &&
+	    (trapped & BIT(addr[5])))
+		return;
+
+	dsa_default_offload_fwd_mark(skb);
+}
+
 /* Helper for removing DSA header tags from packets in the RX path.
  * Must not be called before skb_pull(len).
  *                                                                 skb->data

-- 
2.47.3

