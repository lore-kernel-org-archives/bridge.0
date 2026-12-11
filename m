Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015596;
	b=jyKQbMk3hV1xe8ZUQZ7hmhXrIT75kNcnM5xr9t3ydIZiw+eDzBS+lit0aa+t6I3HHnDy
	 OFD/YfH7tOA/Qj1Z3grxkrQ/jTUKU1oDX247kfjlzYRqDDLV3euKVy8QUTxwo4NO2yw/o
	 mrfK8lsQdScEaiKQpm6FvcPmoOrSiUgze5RBt7cIKNuiTNJ6XXDj+JrMz3btbmmQjIea8
	 Zlb4nGBLP5g4quXAEzBv75FdkCdpF6faltbnVIVJZSe4WCUvRXzW7ShkfZOmgCAtRrnGc
	 veJTxJGQVZYbDUyGmVYUB9pPV8+NLR9htJqEXhREmUzYSV9kWaOQcdJxO+OYmXwX8FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qqWxGvPLrKs9eaSnoh/JTBBf3AdJqqYMBOW99LBs66Y=;
	b=F/9ixikDRgc2Qd1thTVjMSW3ejCaGewpqrzEI7hZOayzDBxlX80zTR6R/bN+C9SHR7Ne
	 Ww0hdgYYMOcLBaOmdqMLLmZbzN3LoVvW1E5PqaBYBMR1LxeCtiyS02tuyJw5Y6qbPEQMS
	 m8fOosgRjy/zB1xvSr4/y0A6pqSEL95kpAg28nZQ+UO0EE8W14pZcjbW3NQsxr+uyWT7s
	 WHW3s4lgU9nzaRsmAYYCWPE512vksxt8X6/wpl+whYVSN+oW084MAOaarZlYo8aIOEDNz
	 DM1m2Yz+YkGl1p1ZbUIikSWysBOCMFQIOPCBviRQAows3ZoYvnNEoSeqZnVu4Ly0xqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFKkyRwh;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14A7606A31A
	for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 18:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFKkyRwh
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9217fbf97fbso7713326d6.2
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 10:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015595; x=1797620395; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqWxGvPLrKs9eaSnoh/JTBBf3AdJqqYMBOW99LBs66Y=;
        b=dFKkyRwhNx+gZLGy8K4By1qZmsz/o+1y3T/ycoF5u9hAu6O0PXEi5IRGQnDtTLGJDI
         Lq5wmpeddKvnjCmtzpb1AQcegDcpWdZ5oNGWgE07Ma9BfeTcmBlibJQ2qr1XhpzlHDzB
         Y/rGJi5IheDRM8G3Q5U6IPJrfW+Xhe9VxNJIEnGgwt5R0m5UBAjvQCPEOZ7zPoqONgwg
         YfwqT8GmSZvPaYrX9kJSAYR2/yK1GKdQXR3f+PQ2HdWxpgMhK1WKEvSKhdIamLNyrzNI
         PLUip1L4K3+3nZG1eqSvSwiChhiytdX46coEyADqrUmMydRBZ29HpxcjfMGLldYshU6E
         jHGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015595; x=1797620395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqWxGvPLrKs9eaSnoh/JTBBf3AdJqqYMBOW99LBs66Y=;
        b=DJK7RdNAS1AFmt5chdKsY+zQ5NpC8elFejyFKWs/utV0Qlfb00aRVI+5Pftd3KqG7w
         JePbTLgwaZyl2mTci22tp6mwtFjrrJp6pgG9TPjRPSU+CtLan48K9BWRJXyzGrWIUbKP
         i2RHwXb0/hfp47XSfBYIyZ4oVpoGky6ptlptgGk1blKCnqfDXSFPWnePWKOcxUNsd7wB
         ZUmtHfEBsGqyCRXWjEy2iH1XLcU1hto6qATgzCra9ZNbbbf3LlS3EMR/WWhZdI5VOYSQ
         ZPeTkf0VjXOzmxzxvtABucrCPgNqa4m7bL+O9KJWayjHrMIHbiTq70UihWB9ffCwVvH7
         gXyQ==
X-Forwarded-Encrypted: i=1; AL+hErFmO8zh/7/ZCqracqFOzpS1L3jS+OG3CeguG+dbCuywpZ0TukTVq9KoxPsrJvhuYWXUrT8/j4E=@lists.linux.dev
X-Gm-Message-State: AB4q+uE5SySc/HvR0TyXc3cJWzFWWGh8aUTj2dLFjsur1eQjpq/1TKL9
	xDjAGsQXyC2NOJHeOS1FPl/sMl18qITa40ja2CgTewnr+9uqYTPMHOcm
X-Gm-Gg: AZFdTZd2kxMjjrsphOu31ws+VMaiiQMn/7cB05gbFWuvFJN5+n6orim7zWqRMoVDtsJ
	CvWYDLtr40ooqI1nDBzFkGIRGm9U/Bihy/wdyfX3br3g7+tiHGBvouvwRWWP8lEhoT1CH5Dn5ST
	i5xuXWSXPrg6XNRTWchKEvJZGv8TEHCcXNlhaJEZf6oImSTBnpUFcLCK4G0IEr3LyE3Gw4QZgrE
	feMXdstmyLP34+K+FzcWRrYjsoveKcLePvMXbDvBBNP1g4MRH5JrDFx2Unk9bjEREJ/vYaj7BF4
	S0uSmlemJXLh1SWL2Pt50YHNDgPG8Z0fUp5rRL82fRDHmjLCNisbCKjymYNJRzK1FCFpD/rMLoX
	m38e2kHCtQpvP77lI3HZzp+KlO4fAcbtw70AYESrhbOugEcxFQx3yCZQrYgzkDz6CPndI/Ol2LW
	VTibb4E57EWeDtfQgOLE9JQrxPeTJVin73y1DnBKAnSUNbg3RuwJEjr6tYsNDoKEprhyQFOGx48
	anx+IX734lknLz4ajICNr2pfL1UMR45fxfYsxM3b1WFTU7RwqHlKz4HkjaVygF41TOnTbvbrn/y
	DI8iQIxRvVNElcT+YlKogwVvVNTT9P5NklhLGIWTLO56UhmukKhsQkw=
X-Received: by 2002:a05:6214:2408:b0:921:20c5:e3f9 with SMTP id 6a1803df08f44-923e529e878mr52282186d6.15.1797015594896;
        Fri, 11 Dec 2026 10:59:54 -0800 (PST)
Received: from i4-l-hqh5357-03.ad.psu.edu ([130.203.139.71])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3db147esm27582706d6.4.2026.12.11.10.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:59:54 -0800 (PST)
From: Ruibo Lu <dingiso.kernel@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Ruibo Lu <dingiso.kernel@gmail.com>
Subject: [PATCH net-next v2] net: bridge: hand the untagged skb back from br_allowed_ingress()
Date: Fri, 11 Dec 2026 13:59:48 -0500
Message-ID: <20261211185948.931503-1-dingiso.kernel@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__allowed_ingress() calls skb_vlan_untag() for frames that carry an
in-band VLAN tag. skb_vlan_untag() goes through skb_share_check(), which
clones a shared skb and consumes the original. However, the caller keeps
using the original skb, whose reference has already been dropped.

Pass the skb by reference through br_allowed_ingress() and
__allowed_ingress().

Tested on net-next with the reproducer from the report linked below.

Fixes: 12464bb8de02 ("bridge: Fix inabillity to retrieve vlan tags when tx offload is disabled")
Closes: https://lore.kernel.org/all/20261208004820.3727920-1-dingiso.kernel@gmail.com/
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>
Signed-off-by: Ruibo Lu <dingiso.kernel@gmail.com>
---
v2:
- Drop the trace from the commit message
- Use full name in From and Signed-off-by
- Add Nikolay's Acked-by

v1: https://lore.kernel.org/all/20261208205432.4092884-1-dingiso.kernel@gmail.com/

 net/bridge/br_device.c  |  2 +-
 net/bridge/br_input.c   |  2 +-
 net/bridge/br_private.h |  4 ++--
 net/bridge/br_vlan.c    | 10 ++++++----
 4 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59..07e188333 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -65,7 +65,7 @@ netdev_tx_t br_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 	skb_reset_mac_header(skb);
 	skb_pull(skb, ETH_HLEN);
 
-	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), skb, &state,
+	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index b5bd9d680..74f8436dd 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -107,7 +107,7 @@ int br_handle_frame_finish(struct net *net, struct sock *sk, struct sk_buff *skb
 
 	brmctx = &p->br->multicast_ctx;
 	pmctx = &p->multicast_ctx;
-	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), skb, &state,
+	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 7b12ba946..f6b8e5799 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1724,7 +1724,7 @@ br_multicast_ctx_options_equal(const struct net_bridge_mcast *brmctx1,
 /* br_vlan.c */
 #ifdef CONFIG_BRIDGE_VLAN_FILTERING
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan);
 bool br_allowed_egress(struct net_bridge_vlan_group *vg,
 		       const struct sk_buff *skb);
@@ -1849,7 +1849,7 @@ static inline u16 br_vlan_flags(const struct net_bridge_vlan *v, u16 pvid)
 #else
 static inline bool br_allowed_ingress(const struct net_bridge *br,
 				      struct net_bridge_vlan_group *vg,
-				      struct sk_buff *skb,
+				      struct sk_buff **pskb,
 				      u8 *state,
 				      struct net_bridge_vlan **vlan)
 
diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index 43ca46a5b..f88b8c0d4 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -577,10 +577,11 @@ struct sk_buff *br_handle_vlan(struct net_bridge *br,
 /* Called under RCU */
 static bool __allowed_ingress(const struct net_bridge *br,
 			      struct net_bridge_vlan_group *vg,
-			      struct sk_buff *skb, u8 *state,
+			      struct sk_buff **pskb, u8 *state,
 			      struct net_bridge_vlan **vlan)
 {
 	struct pcpu_sw_netstats *stats;
+	struct sk_buff *skb = *pskb;
 	struct net_bridge_vlan *v;
 	bool tagged;
 	u16 vid;
@@ -663,6 +664,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 	}
 
 	*vlan = v;
+	*pskb = skb;
 
 	return true;
 
@@ -672,7 +674,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 }
 
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan)
 {
 	/* If VLAN filtering is disabled on the bridge, all packets are
@@ -680,11 +682,11 @@ bool br_allowed_ingress(const struct net_bridge *br,
 	 */
 	*vlan = NULL;
 	if (!br_opt_get(br, BROPT_VLAN_ENABLED)) {
-		BR_INPUT_SKB_CB(skb)->vlan_filtered = false;
+		BR_INPUT_SKB_CB(*pskb)->vlan_filtered = false;
 		return true;
 	}
 
-	return __allowed_ingress(br, vg, skb, state, vlan);
+	return __allowed_ingress(br, vg, pskb, state, vlan);
 }
 
 /* Called under RCU. */
-- 
2.43.0

