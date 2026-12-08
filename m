Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760972;
	b=o0EvTnLXrN5FvrkjOeGc0TIlZ6fOiUOi9vqjaJbSTXJDu+/NHmJVRp+O9SMRoG9+cstu
	 KVX6FqwTlaKmDzGMXLFUMMpSolxHWF3WSlCMjaMgc043kIHqi7Xm23RZreaOJlYl/Kbz2
	 EvzxY9CCgLXcLhX1BsUkiLSIDmAepA3dCqG1oBYa18cyyXtezMXGjJt0Bl4Si5jDaJ8F1
	 2Rtz0eW9XmzpsGR2aeR1BdrlVV4yvIJ/Jk3mmyfSCK6QhMAjhArqqMEAfRRFm57oLnomW
	 nfq2zzvDEYEwLoHYuCSIxyugqI71UJCUSZIquYmypctPHG0Vn93vhN9nnRCqYSsXBIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760972;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qTnhwqFUJzA8l28rG8u966YgnKB+qiud8GRc5HdmRn0=;
	b=bxN9GDHzWWFhmoRV6+A9w1rJb5zAUAyyekQ1r7+q9/MQUfeYc5feS/FsjX++pvMXu7SC
	 vJ2UJUzwJGErpQsytIq2XzKSWFrVkzmcH1zQZoJdoYCGE6PKoq9jE5lkiqVg5ik1pb9Y8
	 K199O/IkbSgF9ZO4TjopDhORDp8/q2+Ypzwm60x9ePL+vwV7USvyxG4tkd2Hfh+4m8QEy
	 n8cw73Y6RcLXdo4dYTO2BuUOxDu9W4nWY/HvOmvvHZQozNoaQ1xAtojXiM3EGsGjaWEi9
	 ejLXghU0ojlJKQBo8CUQGfCskfJBXG09LJ2trsG/2QIs/CLdBilBY4LYyglb+S/gTZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO5DYILO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49AC606A334;
	Tue,  8 Dec 2026 20:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO5DYILO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796760972;
	b=N7axwMLwgDDAkgAaSAGPSIndiTWkzi2tYBAcV+b7ULKzH7jqtIw1SnY+wW4FBmTrUYuz
	 jMCzHAauVtRVhCyxHkKuqTtH3Bq9QbedM1oJuFCydKPsgv/KWPMeKGvy/sIVXyCtcV9jk
	 PQ2zjcj/aWXaywbSNe2h4ldtKpaRIHGtI+KATq2Gp9lJ0zbgui3i5yjr9Lg0Me1J4D62v
	 j6mig5cbEM8j7yfJaY7BfDKJx2TlPYDjoI0S2GZjNAzpU9L7QxskUrZQnNrRt91D2SPHc
	 qDhTReSa2hYif/XvGlGqe5ZNiEgqrHev+8PrEbWzRKE0WKB5CEM25HWn4my31Of6JvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796760972;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qTnhwqFUJzA8l28rG8u966YgnKB+qiud8GRc5HdmRn0=;
	b=knflgXla6sAMU8R5ED+FGrzkfQBatvoDmwZAuPFY/znH4DD7F7kc/8xQ1w0EqIOFE61C
	 ZcaJJ/lBGfwxofCy3oUZ8ikcyzVbMOTcomtPKqbkp5fgiwQAHq4xjzJTLfMuYgd8I7ens
	 Hpt5Kin70UsZxTl8jh0PczdQQcFjkBdvOdNP/gNfp0xzOWbo9WOnJxMFbkwiiPQkFsc+8
	 MFnNiVmCYr/sZz9Q4jZb+qjutkHNXbDneqZPUIlmNJS9YrfQIiOPEOsFvuBxpg1rHi2FU
	 ZP28lbNLnDKxps3AWnB0lJSqKbCcnBisACq6gQsNtsZloK7MZ79UBWgIyufIHG/jFMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9D2111F00936;
	Tue,  8 Dec 2026 20:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760972;
	bh=qTnhwqFUJzA8l28rG8u966YgnKB+qiud8GRc5HdmRn0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dO5DYILOOPZVURVwCb4lSpwbWYhJ2axq/tEs37o1FNBRRSZUoDmBmXu+NO5mLhN+Z
	 GWyYA5/n/YTZXBRiIgzvtjpJlvHcvokXe5m12RR86RItTr4sAtQbS3I1hyEvOXLu1J
	 XpHeOyu4Kotkq7/I15ijJEgG7za2Gfm0rQRuwZ9kXAmks07VFUAjaV2O0fBEyenRq5
	 /oWjBMtU1CL76RE5kxZMQLeuC8K6OnakOvhLvxknHEktk5crKH8sw6IHnjCsbrnac2
	 BXCDrhqUO1rjBYbUy2/NMdWhfwl3G8E+xhNaehyMEDM4Vk8BWZs9XqYDZK6Uz/rQnH
	 hPSfu6+A/9yqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2924B5152D;
	Tue,  8 Dec 2026 20:16:11 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 08 Dec 2026 20:16:08 +0000
Subject: [PATCH net-next 1/4] net: bridge: mdb: notify switchdev only when
 a group is joined or left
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
Message-Id: <20261208-mdb-pair-v1-1-eb19e70f21de@wizle.tech>
References: <20261208-mdb-pair-v1-0-eb19e70f21de@wizle.tech>
In-Reply-To: <20261208-mdb-pair-v1-0-eb19e70f21de@wizle.tech>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>, 
 bridge@lists.linux.dev, linux-doc@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796760969; l=7771;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=fc3UhokBraJyFV1n15Mo6pFKG5bFo9jCbuBfsvj9yHo=;
 b=nCpHamYANM7uYAMwSo9aduKLg6u7pRVJgY+0hdNSzhHdZ0vr98TjXDkj0yAJ53mq17ZEhMy9d
 tA9z0Z1zCXnCvO3Le0OegHCm83GUwdj0Gi0EyGw8cGtP7tE1mGASmBT
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 8bit

From: Anatoliy Oleinikov <admin@wizle.tech>

The bridge notifies switchdev of a port group not only when it is created,
but also when it changes: on a replace, when an IGMPv3 or MLDv2 report
changes its sources or filter mode, when its group timer turns it to
INCLUDE and when its (S, G) entry is blocked or unblocked. A host join
that is replaced through netlink is notified again too. Each of these
reaches the driver as one more addition of the same MAC address and VID,
while the deletion comes once.

So the additions and the deletions do not pair up, and nothing can count
them. DSA counts the MDB entries of CPU and DSA ports, and an entry added
more often than deleted stays there for good. A driver whose multicast
entries are keyed by MAC address and VID cannot count either, and when
two IP groups share a MAC address on a port, the deletion of one of them
removes the port from the entry the other still needs.

The MDB object has only the MAC address and the VID, so the changes do
not concern switchdev. Notify it only when the host or a port joins or
leaves a group, and send the changes to user space alone, as is already
done for the offload flags. A replace does not add the entry again, so
keep the offload flags it had: user space gets them with the replace, and
an entry whose offload failed stays so until it is added anew.

Suggested-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 net/bridge/br_mdb.c       | 35 ++++++++++++++++++++++++++---------
 net/bridge/br_multicast.c |  8 ++++----
 net/bridge/br_private.h   |  4 ++--
 net/bridge/br_switchdev.c |  2 +-
 4 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/net/bridge/br_mdb.c b/net/bridge/br_mdb.c
index be65976c2..783551842 100644
--- a/net/bridge/br_mdb.c
+++ b/net/bridge/br_mdb.c
@@ -555,9 +555,13 @@ void br_mdb_notify(struct net_device *dev,
 	__br_mdb_notify(dev, mp, pg, type, true);
 }
 
-void br_mdb_flag_change_notify(struct net_device *dev,
-			       struct net_bridge_mdb_entry *mp,
-			       struct net_bridge_port_group *pg)
+/* Switchdev learns only that the host or a port joins or leaves a group, so
+ * that its additions and deletions pair up: its MDB object has the MAC address
+ * and the VID only. Other changes of an entry go to user space alone.
+ */
+void br_mdb_change_notify(struct net_device *dev,
+			  struct net_bridge_mdb_entry *mp,
+			  struct net_bridge_port_group *pg)
 {
 	__br_mdb_notify(dev, mp, pg, RTM_NEWMDB, false);
 }
@@ -736,6 +740,14 @@ __br_mdb_choose_context(struct net_bridge *br,
 	return brmctx;
 }
 
+/* Switchdev is not told of a replace, so the result of its offload stands */
+static void br_mdb_replace_pg_flags(struct net_bridge_port_group *pg,
+				    unsigned char flags)
+{
+	pg->flags = flags | (pg->flags & (MDB_PG_FLAGS_OFFLOAD |
+					  MDB_PG_FLAGS_OFFLOAD_FAILED));
+}
+
 static int br_mdb_replace_group_sg(const struct br_mdb_config *cfg,
 				   struct net_bridge_mdb_entry *mp,
 				   struct net_bridge_port_group *pg,
@@ -744,7 +756,7 @@ static int br_mdb_replace_group_sg(const struct br_mdb_config *cfg,
 {
 	unsigned long now = jiffies;
 
-	pg->flags = flags;
+	br_mdb_replace_pg_flags(pg, flags);
 	pg->rt_protocol = cfg->rt_protocol;
 	if (!(flags & MDB_PG_FLAGS_PERMANENT) && !cfg->src_entry)
 		mod_timer(&pg->timer,
@@ -752,7 +764,7 @@ static int br_mdb_replace_group_sg(const struct br_mdb_config *cfg,
 	else
 		timer_delete(&pg->timer);
 
-	br_mdb_notify(cfg->br->dev, mp, pg, RTM_NEWMDB);
+	br_mdb_change_notify(cfg->br->dev, mp, pg);
 
 	return 0;
 }
@@ -967,7 +979,7 @@ static int br_mdb_replace_group_star_g(const struct br_mdb_config *cfg,
 	if (err)
 		return err;
 
-	pg->flags = flags;
+	br_mdb_replace_pg_flags(pg, flags);
 	pg->filter_mode = cfg->filter_mode;
 	pg->rt_protocol = cfg->rt_protocol;
 	if (!(flags & MDB_PG_FLAGS_PERMANENT) &&
@@ -977,7 +989,7 @@ static int br_mdb_replace_group_star_g(const struct br_mdb_config *cfg,
 	else
 		timer_delete(&pg->timer);
 
-	br_mdb_notify(cfg->br->dev, mp, pg, RTM_NEWMDB);
+	br_mdb_change_notify(cfg->br->dev, mp, pg);
 
 	if (br_multicast_should_handle_mode(brmctx, cfg->group.proto))
 		br_multicast_star_g_handle_mode(pg, cfg->filter_mode);
@@ -1063,13 +1075,18 @@ static int br_mdb_add_group(const struct br_mdb_config *cfg,
 
 	/* host join */
 	if (!port) {
-		if (mp->host_joined && !(cfg->nlflags & NLM_F_REPLACE)) {
+		bool joined = mp->host_joined;
+
+		if (joined && !(cfg->nlflags & NLM_F_REPLACE)) {
 			NL_SET_ERR_MSG_MOD(extack, "Group is already joined by host");
 			return -EEXIST;
 		}
 
 		br_multicast_host_join(brmctx, mp, false);
-		br_mdb_notify(br->dev, mp, NULL, RTM_NEWMDB);
+		if (joined)
+			br_mdb_change_notify(br->dev, mp, NULL);
+		else
+			br_mdb_notify(br->dev, mp, NULL, RTM_NEWMDB);
 
 		return 0;
 	}
diff --git a/net/bridge/br_multicast.c b/net/bridge/br_multicast.c
index 907918b31..c1f089931 100644
--- a/net/bridge/br_multicast.c
+++ b/net/bridge/br_multicast.c
@@ -620,7 +620,7 @@ static void br_multicast_fwd_src_handle(struct net_bridge_group_src *src)
 		sg_mp = br_mdb_ip_get(src->br, &sg_key.addr);
 		if (!sg_mp)
 			return;
-		br_mdb_notify(src->br->dev, sg_mp, sg, RTM_NEWMDB);
+		br_mdb_change_notify(src->br->dev, sg_mp, sg);
 	}
 }
 
@@ -917,7 +917,7 @@ static void br_multicast_port_group_expired(struct timer_list *t)
 
 		if (WARN_ON(!mp))
 			goto out;
-		br_mdb_notify(br->dev, mp, pg, RTM_NEWMDB);
+		br_mdb_change_notify(br->dev, mp, pg);
 	}
 out:
 	spin_unlock(&br->multicast_lock);
@@ -3076,7 +3076,7 @@ static int br_ip4_multicast_igmp3_report(struct net_bridge_mcast *brmctx,
 			break;
 		}
 		if (changed)
-			br_mdb_notify(brmctx->br->dev, mdst, pg, RTM_NEWMDB);
+			br_mdb_change_notify(brmctx->br->dev, mdst, pg);
 unlock_continue:
 		spin_unlock(&brmctx->br->multicast_lock);
 	}
@@ -3218,7 +3218,7 @@ static int br_ip6_multicast_mld2_report(struct net_bridge_mcast *brmctx,
 			break;
 		}
 		if (changed)
-			br_mdb_notify(brmctx->br->dev, mdst, pg, RTM_NEWMDB);
+			br_mdb_change_notify(brmctx->br->dev, mdst, pg);
 unlock_continue:
 		spin_unlock(&brmctx->br->multicast_lock);
 	}
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 7b12ba946..75a2f7bb6 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1162,8 +1162,8 @@ int br_mdb_hash_init(struct net_bridge *br);
 void br_mdb_hash_fini(struct net_bridge *br);
 void br_mdb_notify(struct net_device *dev, struct net_bridge_mdb_entry *mp,
 		   struct net_bridge_port_group *pg, int type);
-void br_mdb_flag_change_notify(struct net_device *dev, struct net_bridge_mdb_entry *mp,
-			       struct net_bridge_port_group *pg);
+void br_mdb_change_notify(struct net_device *dev, struct net_bridge_mdb_entry *mp,
+			  struct net_bridge_port_group *pg);
 void br_rtr_notify(struct net_device *dev, struct net_bridge_mcast_port *pmctx,
 		   int type);
 void br_multicast_del_pg(struct net_bridge_mdb_entry *mp,
diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 10f3aea6a..908f11c98 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -538,7 +538,7 @@ static void br_switchdev_mdb_complete(struct net_device *dev, int err, void *pri
 		old_flags = p->flags;
 		br_multicast_set_pg_offload_flags(p, !err);
 		if (br_mdb_should_notify(br, old_flags ^ p->flags))
-			br_mdb_flag_change_notify(br->dev, mp, p);
+			br_mdb_change_notify(br->dev, mp, p);
 	}
 out:
 	spin_unlock_bh(&br->multicast_lock);

-- 
2.39.5


