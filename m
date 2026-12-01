Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126395;
	b=r9LShUDQYh1aL/pf7M+hVZ186ql65a7XO8X+8ARIZ/mUGcmkCAvdhmX2eyhql57Mt9xY
	 QC4jD7yoQKZQC6mW/MpaAFD3HTJRMS3o5ug/T2bpFl8Yxf76lRAxFDYXKwiueuB0Cb85I
	 2Eh4hNz1dHWv8cEVYTnKqUwA+SaPVZlLaGH+l0ZhKyNefYpaLLsiN3rrkxtJrlABU7U3u
	 5oFjMNZBLwaimvliOcDyuy1Bh7zt0+I/cqZT1oMlnHtzUJNvAA2akoqYqXV9NvISTXHnj
	 DO2nkX8tmRN3x4NqKvIiFK6mpQ1T90J3MWFR9UHc/YeJEXIuXRi/oyL0NOSzzrRzo3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=nrpCxAJUKl/lQ9kSbNNKBVzwFSqpTzPp+cYytoxsLlU=;
	b=0yNgYdintftgvEVIdVMMgFhIAvzXdls1tnDffiVCmyOciCaexeNabWti9TAHAEllvRwN
	 LyNeZKvP6NkhtSVtfA60miEal8cRebUISJ3kVduSf4q6VrAaYt3VRsJP5idv6g/O7mjoW
	 22ju6G7DF6+GZEBs7hmg9208dWjtC5clFJ69r88i2KLsK8EBTfrQ52Hz89bBzMjMtCi9j
	 ie6AE4KLbb4OMVsm4BwaUq+UnpeB5WN3faHfGjgCSjyxpPvlJmTfisT3xMG0vqeZUpEk2
	 C13uos6xgKzQucNA0PcoEKSorUVilKURAtnBZvPifYkQDfdCzwV1ZQzktiC3xd0HBfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MoQDLiIl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7144606A32E
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7144606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MoQDLiIl
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 691CA20200B;
	Tue, 01 Dec 2026 12:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nrpCxAJUKl/lQ9kSbNNKBVzwFSqpTzPp+cYytoxsLlU=;
	b=MoQDLiIlA5gpQ9Vy+N54BxTGPAbFDEfTjalwydyF318myfB5kj5raGw6ohSRQddxdSWQ6t
	86zDGmi6O2KfhTuOtuaSELadDojBRW6GwsfRNJ1KGYujPh4KJt0N0es6YejMZLzu/9DU4t
	42FU7qReUrXLYhCqgNolB+MzBJXAS+o63X+cBG6BpMaGwFL7cgWrQCMl4Z2lYuqUObVqmO
	1eSLsGA7rHeqnUhv7L7oPhOWUc+4zWsUZLTK9ufqqaneuOKtzDIKDM9ckVVvNcxsIMpS7g
	xeReJC5IDe2Jc2kThpy8vE8RFqHW2Pz6y5JqgyV7itjGfki5L7gybnJQOOeA9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nrpCxAJUKl/lQ9kSbNNKBVzwFSqpTzPp+cYytoxsLlU=;
	b=No9mF8IugrcfEDOoZBhBR72YRQwHXafJmYVzHRXmTLVl1QGND2kg5ussdB1Ac8PRUyd6QH
	IsewQDJLqJaE+PdSjBFQxRH2Tc0WN7dGhj2KI2yCwAUoAApIAB834GSuI1dCpsrNbJmocl
	9JEfNU6lIe9JCqcVS2wVq2HzmZ+ZqbxucPKHcG3fuX58ciHW3a3uOSp3zCcz8nkDJo0RfT
	qu654UhbL3O18Qy7E97MDS/WcSavidHjO54wE2+zh9YcQpXpJS3nyxd1vp35m2WZiZSGzI
	nJI2crg+Hz5rfkD4YX+N7XlUDyIzsxM4cWybC2BqR+uLOylLDgjFP4ZNFDyhfQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126388; a=rsa-sha256;
	cv=none;
	b=OIyEKVKaPy1afmHkHT+RYDwIo6zaPDQI+rV8QGXasskqAk69iZzXKFlatraZYRBTyv3w+W
	6k5CBblFnvNIQb2hPA6ixabI5ihyYMDDxN30l0VxdnPCd8/nbpGH3enBflq/+nKhdScZ+R
	pe0hPddTz3lMEGt+KcXwPfjRef8h0/jrhDHzv9qiP1J6pClQ6/Vi/rvLFwZrfdEZtS3Pgd
	QyyFx6REA7xUsQLuGEtOyA5r9zV2eKq25c0ObIof59YCKuhZHsX5p42QyCvtZc6SZN62/I
	T/t8IujAG0GtbuC78mH6rVaA6VWojreGw6Rx+qQPX4FND7hTI10J7U/fUdPPyA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 39572380CEA; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 12:59:46 +0100
Subject: [PATCH net-next v2 3/7] net: dsa: tag_ksz: do not mark trapped
 link-local frames as forwarded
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
Message-Id: <20261201-ksz-stp-link-local-v2-3-5dd1201d67c6@pengutronix.de>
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

Do not mark a link-local frame as forwarded in hardware if the switch
trapped it to the CPU. The switch did not forward such a frame, so the
bridge has to decide whether to forward it.

Not all Microchip KSZ switch families trap the full set of link-local
groups. The KSZ9477 family traps all groups from 01:80:C2:00:00:00 to
:0F except :01. The KSZ8873 uses the same tag as the KSZ9893, but traps
only :00 and floods most other groups like normal multicast. These
flooded frames must stay marked, or the bridge would forward them a
second time.

The switch driver therefore gives the tagger a bitmap of the groups
that the switch traps. No driver fills the bitmap yet, so frame
handling does not change with this patch alone.

The tagger now reads its data for every KSZ tag, so the KSZ8795 tag
gets a connect callback that allocates it.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- Use dsa_link_local_offload_fwd_mark() (Andrew).
- Commit message: shorten it.
---
 include/linux/dsa/ksz_common.h |  5 +++++
 net/dsa/tag_ksz.c              | 25 +++++++++++++++++++++++--
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/include/linux/dsa/ksz_common.h b/include/linux/dsa/ksz_common.h
index 576a99ca698d13cc3debd41a310502b29fc85c63..cef71188a6c651dae37d4238b527c89a303f6b79 100644
--- a/include/linux/dsa/ksz_common.h
+++ b/include/linux/dsa/ksz_common.h
@@ -32,6 +32,11 @@ struct ksz_deferred_xmit_work {
 struct ksz_tagger_data {
 	void (*xmit_work_fn)(struct kthread_work *work);
 	void (*hwtstamp_set_state)(struct dsa_switch *ds, bool on);
+	/* Bit N: the switch traps frames to 01:80:C2:00:00:0N to the CPU.
+	 * A switch driver that traps link-local groups sets it in
+	 * .connect_tag_protocol, before the tagger receives any frame.
+	 */
+	u16 link_local_to_cpu;
 };
 
 struct ksz_skb_cb {
diff --git a/net/dsa/tag_ksz.c b/net/dsa/tag_ksz.c
index b0340a7be8c9a6dcd52a64117e10fe3e134026e6..413794e97e1594931ad0505b88299b47030d2172 100644
--- a/net/dsa/tag_ksz.c
+++ b/net/dsa/tag_ksz.c
@@ -48,11 +48,27 @@ static void ksz_disconnect(struct dsa_switch *ds)
 {
 	struct ksz_tagger_private *priv = ds->tagger_data;
 
-	kthread_destroy_worker(priv->xmit_worker);
+	/* Tags without deferred xmit have no worker */
+	if (priv->xmit_worker)
+		kthread_destroy_worker(priv->xmit_worker);
+
 	kfree(priv);
 	ds->tagger_data = NULL;
 }
 
+static int ksz8795_connect(struct dsa_switch *ds)
+{
+	struct ksz_tagger_private *priv;
+
+	priv = kzalloc_obj(*priv);
+	if (!priv)
+		return -ENOMEM;
+
+	ds->tagger_data = priv;
+
+	return 0;
+}
+
 static int ksz_connect(struct dsa_switch *ds)
 {
 	struct ksz_tagger_data *tagger_data;
@@ -85,6 +101,8 @@ static struct sk_buff *ksz_common_rcv(struct sk_buff *skb,
 				      struct net_device *dev,
 				      unsigned int port, unsigned int len)
 {
+	struct ksz_tagger_data *tagger_data;
+
 	skb->dev = dsa_conduit_find_user(dev, 0, port);
 	if (!skb->dev) {
 		kfree_skb(skb);
@@ -96,7 +114,8 @@ static struct sk_buff *ksz_common_rcv(struct sk_buff *skb,
 		return NULL;
 	}
 
-	dsa_default_offload_fwd_mark(skb);
+	tagger_data = ksz_tagger_data(dsa_user_to_port(skb->dev)->ds);
+	dsa_link_local_offload_fwd_mark(skb, tagger_data->link_local_to_cpu);
 
 	return skb;
 }
@@ -360,6 +379,8 @@ static const struct dsa_device_ops ksz8795_netdev_ops = {
 	.proto	= DSA_TAG_PROTO_KSZ8795,
 	.xmit	= ksz8795_xmit,
 	.rcv	= ksz8795_rcv,
+	.connect = ksz8795_connect,
+	.disconnect = ksz_disconnect,
 	.needed_tailroom = KSZ_INGRESS_TAG_LEN,
 };
 

-- 
2.47.3

