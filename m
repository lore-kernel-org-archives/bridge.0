Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535528;
	b=qp2JVuch9sHfoktXiKpoeOKTShZHlrvPaRdjzjOfbYROPfmYvHYGjhHSuSIoKMH3rUmQ
	 /DsXhsEQXOprwIuAfZNqJlk17nccGb9PfbZGocMcxgIZE39ID5WKJkqRnc2n6CE2wNuCk
	 iFScC8FQUCcqB+xyte+h6bJgpl5KQZ68wtvD86nJB49LMHNt3GRY6dlfX38Lpfi6gepwj
	 fSC4vuKGnl/L/DakXBGbQygIMRNXbs3zXTKnuIJvrZ9yIfauHg5DUfytJ+GtMpCzFk+Am
	 wv+3aV4KbjejJWHiYf9+HhbFico5R5UUbfWs1L0/bnmkaQH4I1C8xAIzrbX/JoeGIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535528;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=xJ1iXCVDjaGzmRBcqWBdtJQ4KibPPRSR5C6dYK5qY3o=;
	b=j+Y6OPZeo6EdUXxcCrQgVdGt03dDbADrTmz28fIiVZothFldF/aoVKzyfTGYZSSOg9cE
	 9bXhMAEQ5yLDSy5W39k1hZ/b6TVysgznTEFhNbWYi54JQxIlBkFjOpejt7kKxMOM+wXUs
	 Mfbv/AoeRw/+x2FK+TuYpZhUSHcOVTB3wGjHcUW6y7NjeGfJgBC9+OF0d8Xw7zs0d1yUM
	 j8x181XQ2mSjehlyP1vbiZB366x6lqTYjZ8Dz6c+RI6nbL5ZKtluFQL/gqlbFMbtF7tGF
	 z0YUpQenTZOvRKTS6Ep3XHgDHiJbHFcRs1ZYBzSsfxi5vFNVvcX7EQ88ApCZNElLx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BCqV60X2;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA21D606A69A
	for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 19:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA21D606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BCqV60X2
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so721320a91.1
        for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 11:25:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535527; x=1798140327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xJ1iXCVDjaGzmRBcqWBdtJQ4KibPPRSR5C6dYK5qY3o=;
        b=yYtbICfpNJ0WDn47NM8A9xjpapMEzkscL71QDHI02k+dYTLxl7GjAXKpnE0aMm5Jo+
         zDC9wQyyns8LrT4tg56NTYJ+ngcaaMhRfZtuQus9luLJF5rcck53C8h7hX6vTSQY5fFy
         61zaHkaMswJYLtyv894K9KeRepntAAXtsCTRCCNClLdOtQeNsOy3mYO3JVrTjmmL+jZf
         K1jgivbIC4pQMLXIhtzDALY05ecRFPVtmP9mC7d7R3g7NgCuJwRWCJNQNwjR/Iu4Jys5
         GaeMPgj3ev4Zd4JFLCNv08dnlkFL/8lsD6CleVCjVEKZekECdrO4WbChPy17H/zLyL3V
         PjXQ==
X-Forwarded-Encrypted: i=1; AL+hErFBg2l//E4m2HTfNs3TwWQICDxdPf3hy+WF+kgv5Y2SmWel5pzWtY1n1D72wsihLJQLG7bu2Bs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHPMocZ8xA9GY0dMUNQXete86ax8O4u5H51xutE6UHpUnnZS9ZB
	FqFSV3AQQwCVZ5PJCGl+ZQTUuyU9ATZ9uFlJzXuk5eVTSBVPfqImrpCrIStmKj5iaC73RU2bbtj
	YJFVWIyA/ZVZpTMHEOohLV1CFTVV/O/RU0bNEphpeQI+NGE4cihqLZdyPfrReL2uxyWGwWLeRUv
	lnmKfQXTObinrVV01vq8TU5u9bQxgiK0cFMOin8l+eFJfOls+j60iKUbpqZ693QuuyvQROs+Fm3
	ALzjCuwS4wqpfys
X-Gm-Gg: AZFdTZf8cXtboAcT2aerm2aMj2Lrkz+qkiPDXedfi44RajsBXyFvK+uNB/eCMFkW77m
	HdLAPTlFPLcm1hvDWot7Z6WEbpEbG0NBlmvlWC+PkKwvfPNi5OeomsFRf0um/S8Egnk9+aPvMgb
	9rB+7e9uswkcG4oPAOgjs5IgrqoDJHbR7XC7sSSx6WfWaPt4BD1iTGKq/pNjVp0YwFx1GgNYQMK
	k8/kU11pFb9KY9+i6zMTf2hXzjebjRi/e27vsA4LS6Sto7ITZWVFNWxjFziKyGCQMrz9PKGGzab
	8j6e1UWy12vFz14AjdOvMpwN144XIoaWmLd0LOoKWfkbsNDc1vFpcvPV4U81rDKePBy15VtG+2p
	LbreyGCgyKQM1E9AcEhDpvhMP3tjEX9xzlLVfoEiexHlKcFWxmD2zZGc37vYXaY7Xdx2S9tLpvK
	plZofmSSOxZN/5uvSXWos6XpnPy9Xcs5oTCO9l8mHSYmnkPge10yg=
X-Received: by 2002:a17:90b:4d87:b0:3b9:2fe2:2bb with SMTP id 98e67ed59e1d1-3b96fe7d194mr2394939a91.31.1797535526695;
        Thu, 17 Dec 2026 11:25:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b93488f5f4sm4266174a91.0.2026.12.17.11.25.26
        for <bridge@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243bd38af6so25219166d6.0
        for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 11:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535525; x=1798140325; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJ1iXCVDjaGzmRBcqWBdtJQ4KibPPRSR5C6dYK5qY3o=;
        b=BCqV60X2xAz89fLMU9uGKI//IrcwPswSICAUGttkOni9/2Lwf5pYzYX5V0iO+PJUET
         JIb+xQEEBcEdwoWpHApm08IowGMt6JSNjpss7N3CIqBPWzyaleyOvSQwEFMxAAraXlTG
         a/mbL9SrZMr7YUgSixd7Y3NvvWoHiJapYoilw=
X-Forwarded-Encrypted: i=1; AL+hErGBbPOz9xaIp499efB9wk9Sh1FzZClqed1Tem7OynmBlYBZqbuTj+2hHrVEdl5/JNwb5q7mme4=@lists.linux.dev
X-Received: by 2002:a05:6214:4112:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-924533a4786mr55409496d6.46.1797535524808;
        Thu, 17 Dec 2026 11:25:24 -0800 (PST)
X-Received: by 2002:a05:6214:4112:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-924533a4786mr55408446d6.46.1797535524134;
        Thu, 17 Dec 2026 11:25:24 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	olteanv@gmail.com,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 3/8] net: flow_offload: allow drivers to validate and invalidate cached paths
Date: Thu, 17 Dec 2026 11:24:52 -0800
Message-ID: <20261217192457.2164510-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A classifier can lack the mark, DSCP and output-interface context used
to select its forwarding path. Provide optional owner validation and
invalidation callbacks so an accelerator can validate the actual cached
routes and Ethernet peers without mistaking a partial FIB lookup for
proof that a software path is stale.

Retain direct-path dst references for hardware consumers and mark those
held only for driver validation. Keep the existing automatic route-check
policy for direct, neighbour, tunnel and XFRM paths. Validate without
creating a neighbour; missing or unsupported context is unavailable
validation rather than a stale software owner. Optionally return the
authoritative peer MAC from the reverse direct Ethernet path.

Invalidation marks the owning connection for teardown. Owners retain
cookies through an RCU grace period after DESTROY and drivers stop new
callbacks when rules are destroyed. Keep conntrack ownership until the
asynchronous deletion completes.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase onto the new net-next baseline and the updated standalone
    flowtable ownership prerequisite; retain cached-owner API semantics.

Changes in v3:
  - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
    cache validation, and bridge STP accessor preparation. Keep this patch
    independent of bridge, netevent and network-namespace changes.

 include/net/flow_offload.h            | 14 ++++
 include/net/netfilter/nf_flow_table.h |  8 ++-
 net/netfilter/nf_flow_table_core.c    | 12 ++--
 net/netfilter/nf_flow_table_offload.c | 97 +++++++++++++++++++++++++++
 net/netfilter/nft_flow_offload.c      |  6 +-
 5 files changed, 128 insertions(+), 9 deletions(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee143080..ab5c0677debb4 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -697,6 +697,20 @@ struct flow_cls_offload {
 	bool use_act_stats;
 	unsigned long cookie;
 	struct flow_rule *rule;
+	/* Optional owner notification when a rule no longer represents the path.
+	 * Call under RCU; the owner retains the cookie and callback until a
+	 * grace period after DESTROY. Drivers must stop new calls at DESTROY.
+	 * The callback must not sleep or call back into the offload driver.
+	 */
+	void (*invalidate)(unsigned long cookie);
+	/* Optional cached-path validation, called under RCU during REPLACE.
+	 * Return 0 for a valid path, -ESTALE for a demonstrably stale path,
+	 * or -EOPNOTSUPP when validation is unavailable. Do not sleep or
+	 * call back into the driver. The callback does not invalidate its owner.
+	 * If ingress_mac is non-NULL, also return the peer MAC from the cached
+	 * reverse Ethernet path, or -EOPNOTSUPP if it is unavailable.
+	 */
+	int (*validate)(unsigned long cookie, u8 *ingress_mac);
 	struct flow_stats stats;
 	u32 classid;
 };
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 9bb46457c1920..e2889918ceaa9 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -154,7 +154,8 @@ struct flow_offload_tuple {
 					encap_num:2,
 					needs_gso_segment:1,
 					tun_num:2,
-					in_vlan_ingress:2;
+					in_vlan_ingress:2,
+					dst_validation_only:1;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -305,7 +306,7 @@ nf_flow_table_offload_del_cb(struct nf_flowtable *flow_table,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route);
+			     struct nf_flow_route *route, bool keep_dst);
 
 int flow_offload_add(struct nf_flowtable *flow_table, struct flow_offload *flow);
 void flow_offload_refresh(struct nf_flowtable *flow_table,
@@ -313,7 +314,8 @@ void flow_offload_refresh(struct nf_flowtable *flow_table,
 
 static inline bool nf_flow_dst_check(struct flow_offload_tuple *tuple)
 {
-	if (!tuple->dst_cache)
+	/* A driver-only reference must not change direct-path/GC semantics. */
+	if (!tuple->dst_cache || tuple->dst_validation_only)
 		return true;
 
 	return dst_check(tuple->dst_cache, tuple->dst_cookie);
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 1cd12a7722f8b..adc6b38c06639 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -96,7 +96,7 @@ static struct dst_entry *nft_route_dst_fetch(struct nf_flow_route *route,
 
 static int flow_offload_fill_route(struct flow_offload *flow,
 				   struct nf_flow_route *route,
-				   enum flow_offload_tuple_dir dir)
+				   enum flow_offload_tuple_dir dir, bool keep_dst)
 {
 	struct flow_offload_tuple *flow_tuple = &flow->tuplehash[dir].tuple;
 	struct dst_entry *dst = nft_route_dst_fetch(route, dir);
@@ -127,7 +127,9 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 
 	switch (route->tuple[dir].xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		if (route->tuple[!dir].in.num_tuns) {
+		flow_tuple->dst_validation_only = keep_dst &&
+			!route->tuple[!dir].in.num_tuns;
+		if (keep_dst || route->tuple[!dir].in.num_tuns) {
 			flow_tuple->dst_cache = dst;
 			flow_tuple->dst_cookie =
 				flow_offload_dst_cookie(flow_tuple);
@@ -162,10 +164,10 @@ static void nft_flow_dst_release(struct flow_offload *flow,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route)
+			     struct nf_flow_route *route, bool keep_dst)
 {
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL);
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL, keep_dst);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY, keep_dst);
 	flow->type = NF_FLOW_OFFLOAD_ROUTE;
 }
 EXPORT_SYMBOL_GPL(flow_offload_route_init);
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 11434cfb105b7..f814f599d19d2 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -7,7 +7,10 @@
 #include <linux/netdevice.h>
 #include <linux/tc_act/tc_csum.h>
 #include <net/flow_offload.h>
+#include <kunit/static_stub.h>
+#include <net/arp.h>
 #include <net/ip_tunnels.h>
+#include <net/route.h>
 #include <net/netfilter/nf_flow_table.h>
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_conntrack.h>
@@ -885,6 +888,98 @@ static int nf_flow_offload_alloc(const struct flow_offload_work *offload,
 	return 0;
 }
 
+static struct flow_offload *nf_flow_offload_cookie_flow(unsigned long cookie)
+{
+	struct flow_offload_tuple *tuple = (struct flow_offload_tuple *)cookie;
+	struct flow_offload_tuple_rhash *tuplehash;
+	struct flow_offload *flow;
+
+	tuplehash = container_of(tuple, struct flow_offload_tuple_rhash, tuple);
+	flow = container_of(tuplehash, struct flow_offload, tuplehash[tuple->dir]);
+	return flow;
+}
+
+static void nf_flow_offload_invalidate(unsigned long cookie)
+{
+	flow_offload_teardown(nf_flow_offload_cookie_flow(cookie));
+}
+
+/* Look up the next hop of a cached IPv4 route without creating an entry:
+ * a neighbour which was garbage collected does not make the path stale.
+ * Must be called under RCU.
+ */
+static struct neighbour *nf_flow_offload_neigh(const struct dst_entry *dst,
+					       struct net_device *dev,
+					       const struct flow_offload_tuple *other)
+{
+	KUNIT_STATIC_STUB_REDIRECT(nf_flow_offload_neigh, dst, dev, other);
+	return __ipv4_neigh_lookup_noref(dev,
+					 (__force u32)rt_nexthop(dst_rtable(dst),
+								 other->src_v4.s_addr));
+}
+
+static int __nf_flow_offload_validate(unsigned long cookie)
+{
+	struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+	unsigned int dir;
+
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+		struct flow_offload_tuple *other = &flow->tuplehash[!dir].tuple;
+		struct dst_entry *dst = tuple->dst_cache;
+		struct net_device *dev;
+		struct neighbour *neigh;
+		u8 mac[ETH_ALEN];
+
+		if (!dst)
+			return -EOPNOTSUPP;
+		/* This is the actual route selected with the packet's policy
+		 * context, including mark, DSCP and the reverse lookup's oif.
+		 */
+		if (!dst_check(dst, tuple->dst_cookie))
+			return -ESTALE;
+		if (tuple->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			continue;
+		/* A stacked path may have a different final Ethernet neighbour.
+		 * Do not mistake that unsupported context for a stale owner.
+		 */
+		dev = dst_dev_rcu(dst);
+		if (tuple->l3proto != NFPROTO_IPV4)
+			return -EOPNOTSUPP;
+		/* Without an entry the path is not proven stale. */
+		neigh = nf_flow_offload_neigh(dst, dev, other);
+		if (!neigh)
+			return -EOPNOTSUPP;
+		neigh_ha_snapshot(mac, neigh, dev);
+		if (!(READ_ONCE(neigh->nud_state) & NUD_VALID) ||
+		    !ether_addr_equal(mac, tuple->out.h_dest))
+			return -ESTALE;
+		if (dev->ifindex != tuple->out.ifidx)
+			return -EOPNOTSUPP;
+	}
+	return 0;
+}
+
+static int nf_flow_offload_validate(unsigned long cookie, u8 *ingress_mac)
+{
+	int err;
+
+	rcu_read_lock();
+	err = __nf_flow_offload_validate(cookie);
+	if (!err && ingress_mac) {
+		const struct flow_offload_tuple *tuple = (void *)cookie;
+		struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+		const struct flow_offload_tuple *other = &flow->tuplehash[!tuple->dir].tuple;
+
+		if (other->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			err = -EOPNOTSUPP;
+		else
+			ether_addr_copy(ingress_mac, other->out.h_dest);
+	}
+	rcu_read_unlock();
+	return err;
+}
+
 static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 				 __be16 proto, int priority,
 				 enum flow_cls_command cmd,
@@ -896,6 +991,8 @@ static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 	cls_flow->common.extack = extack;
 	cls_flow->command = cmd;
 	cls_flow->cookie = (unsigned long)tuple;
+	cls_flow->invalidate = nf_flow_offload_invalidate;
+	cls_flow->validate = nf_flow_offload_validate;
 }
 
 static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
diff --git a/net/netfilter/nft_flow_offload.c b/net/netfilter/nft_flow_offload.c
index 530e20c7fd457..a234d9b611f07 100644
--- a/net/netfilter/nft_flow_offload.c
+++ b/net/netfilter/nft_flow_offload.c
@@ -118,7 +118,11 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	if (!flow)
 		goto err_flow_alloc;
 
-	flow_offload_route_init(flow, &route);
+	/* Hardware admission may validate the route used to build a direct path.
+	 * Keep its reference and cookie instead of reconstructing a lookup with
+	 * incomplete policy-routing inputs in the driver.
+	 */
+	flow_offload_route_init(flow, &route, nf_flowtable_hw_offload(flowtable));
 	if (tcph)
 		flow_offload_ct_tcp(ct);
 
