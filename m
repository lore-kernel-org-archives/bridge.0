Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009504;
	b=elftxdHb/aqXqaiMmMPghulS1npir9OOJJUTksvXybWPT/3/UgdfnJ0bjdlRSmfY2oSy
	 jbC8rxLBUXBzbeR/CVlqvXrnCLR62K4M2/qiuFpzzZdhh3lx5Hu9efjdkABKYUNhmmLb+
	 rNacW/LB9P+C5qtnd8Sr1S559zIRGw3Qfq3Q9O/awZx+4vdRLbDDWQ2ztmwtWTzQBOBZI
	 FyR+IopUi467/eGJE09CEtcOB2uh2WxSEwoEJsr+dMBcHYEPxe6hkPC3Rbg7BPwsVRivb
	 0s4IX10vNVMg1V+bzYdv9mzmgCXGiuE5bQuJbQlPdL3ToX9RpOOPe+4oZl+fGHpNGtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009504;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MQ023Xz2Zmg+sCwvPs17S1IeB2YGN2G0gZRsl1equGQ=;
	b=c+ObvAtQ9gesHApwQ4t4wTB+ZdgQJrTInotu/Pouabxnmv+t7EKJTN4KejH4leXqQ6GD
	 w8ymord5lJU9/oXNuPVjCCdzaUo9Wooa4Ycii7grmCSPfAX8OTwnXksjK9/Gwu+gYMD5V
	 RiK8ddyVcQwcRWncl5WwnXxIrcK84FL9Y906wIVq9LnfOpYiqEQV6FFmz5FOwGFI93DET
	 4dAnmHBK/AHT2l6pTVWmQn56BWmjvR9zUpiqTgAANcmQFgkepySSYFcargd4JSPd17/x/
	 MqVPgwCeECY+aihU7tyx62h1IFGt8+iLSix++ZYixSfhfq1WV+b/o166u/G1MsksLmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mdod/Yj7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BEE606A31D;
	Fri, 11 Dec 2026 17:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mdod/Yj7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797009504;
	b=sQ1ce08MCA0rR4FGB0GYHM+tBOxRyuJxwOWZqH/uODE2b7x25La95r7rpsu59Jso3Ew5
	 S2/b6iSd17xqq29+3lt7XxHedFF/3IBMibDExHtUhrzAQyzMLnkSmwRLnAn3pXg2dvcvN
	 oIp1eQC+5WU+HxC52Wpw+gQS54pq9IGDjnfWOZPFqQmH/zI3bxlJHIxSbjLJ2akeaqQhU
	 jc776AgiM308c8G/dTAFt1uFBVaeBXs1GrfyRjzL4zi+QLS79UtVCjqG1Ka1qRoUKpiYC
	 /lL4jf6zf4LOgRd/z5I6C2Ss2uJFPHcKjqFGiFDADqahVRc5fP1Te7f5S0yVAVS8Y9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009504;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MQ023Xz2Zmg+sCwvPs17S1IeB2YGN2G0gZRsl1equGQ=;
	b=rFmlQDHreFfK0BItPYJXtw0QjwNJ3KROaVAE8CGh4yMttGrgDYAT6Lx5wzTPnxETyhB0
	 zxUCBscf/uJVwHEUhVNGNigwC6UVSwh79IuER360bqXR7NOBpyGmw57XQU9HWOqyLXZf1
	 ClQjb27E3qyrzU5n09QRNbFv0hdcDIBuNRI8/MkuJolw0xXtUtw7A19HfaWM8ssuPis0y
	 hlSCn4XQExwiGNwDnIiEPmOTqpCfG99ZVhiH9ztnACsOgZM/Ro3JADvBPdjMt8pp3yzaH
	 4ue9l+ZxmevJr95WjK7WUAXworzXng6KdNiu9+jCbiy1VMUh8xfmmMwd6MS+bsbpuTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B03F21F01563;
	Fri, 11 Dec 2026 17:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009504;
	bh=MQ023Xz2Zmg+sCwvPs17S1IeB2YGN2G0gZRsl1equGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mdod/Yj75mA+CVmRllz+9eGQ1PSFfprm6kkCKK62pMA9Ch9Wm/E1Lp4DRIq02HjIt
	 wT0YztPdRXn10+4zWfoT8vvDsrvWCOM/OodQS6+Y9X3bIN+4NS0Sw6Ol3d4ckOriZl
	 DgSPCZxCk8TAtZLMH8v3GIICPO9lnp15NxjeOVRp4oVJP9CfiO1z1H7emLSVU4+SGS
	 eJ5ZAYEkv2TYkVlWkqgR3OZyoCsLvUcAmgE765qFMBZ2+cgbtxD1T79OgoSV00f/Kx
	 m995Z9ZL2w3HRODGINcTdf2ZjE8galgawcTu6arPUVjD9CXP0LKyIQXWBj9YtTXFIL
	 4H+D7jf8Vc8Bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EE225294A;
	Fri, 11 Dec 2026 17:18:23 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 11 Dec 2026 17:18:21 +0000
Subject: [PATCH net-next v2 1/3] net: bridge: mdb: notify switchdev only
 when a group is joined or left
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
Message-Id: <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
References: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
In-Reply-To: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009502; l=7795;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=nNqGwaov/mhOCUoavWMOqsh45wUF4RhC8IDchTMUBAI=;
 b=PtV/A3HUalqeRockm4Wps0EGGoZUq/I7I+fNcFu4Rkvht2ujIGQsjUEOQCPaG9yzVAauPOc8r
 mdeVRkxsWZNA7JN5lC7LO+8dqMD5DmQ+JRlElb1EVeDEdXrqmyk8g/E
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
index be65976c2f32..783551842abe 100644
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
index 907918b31251..c1f08993199a 100644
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
index 7b12ba946d44..75a2f7bb65bd 100644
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
index 10f3aea6a1f8..908f11c98a36 100644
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


