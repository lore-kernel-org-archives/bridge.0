Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798366354;
	b=AxmV+BkOgFkOWdimk0pffqmL90IUQ0cCnm9NxamAnUSzyv75JQc6NyWiurpPXHMukzo5
	 K94UXqymYNaO06wBKJrnqlmkdc2cSxZ89I5R6F2Gmx10gA+s+A6oisbamcr5aqFHW5uH6
	 rorbSgayglJIZNO6QVsrpoVPFlqHdoEeTIuw1LwVN29W8nncJc8wUdNEMx/4sQtZ+Susl
	 FpDa8jFfK+KM8FeSCU6EYPLGIpiTXt+Jik8VG+JAnLkT54Bp8BJb6ee4MZpbvQkD0PJSw
	 WcTtUfFhbBOyhFmSxXT7DNhqfvj06P6lo/hbPCLg8HBr4MezjI6uZYIRu+GYuBX64pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366354;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zWH1xSnmmTZTQzWeATH3cFiVjVX1LlCVXZdxnQvYoek=;
	b=W5noAsR7JL5M2EsEPm5DDpirkeUoG8s0W+r8iiBO7Rozg4X6IoYzZyMd8fjqYjRpcEoY
	 KapPzOf3YsRtijqk3GCR/zmxWEQcNrxijFXm/bgNroefYzza7LIYPFe+TmDKbIdxzDxf5
	 pbNJ9MiEqoIgaPz58sB0OuQ8qIbTRumTRrCBYlhleFidwRkHRuRXVxfBCLNPTcfeSoH2R
	 NKPCuOowMvd5HRxLKAwDZGXl6+CZWjfff55jVWvUBI0XwOHEu6AxZTOCOs/o11yVCbSmC
	 jSCgcwp8jU0+hv3gL2Tkh0z22qwk2aknsjp9su4Q+6/OZemuPI834OOU/nKwv8uJryg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUfio+EB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D87606A334;
	Sun, 27 Dec 2026 10:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUfio+EB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798366354;
	b=DiTTkUP+t0E/fLDSArgKWyvzaVN5nkbPAibuRpxDb76VMfna0y0wNO7+tNr+vsoV5v0R
	 4BmQl9CyCV7JmAVhHtTMELZ4mnN3lu4eNhSo/QsbZS4Vgu15KAw+tfE09XxHDFbHThbvQ
	 1PGR5V5YF/OCl+wFzrHxkn3pcamDqJ5O7sjIYbW4hnJI2ik1bJywb1Nni3P/D6HUpQvKe
	 67rRRZyyh/Wh19g8pj1iTgaLpoqN52vOnOhq5Lk8FjP11jJbbDocxUHEgk8zljuyKohk9
	 hXp8Y7fdDHsyL7D4hCPnR0gq0t6ThGahQJV0TgFTaDGZBZkjVpzox7STbQbhadYunBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798366354;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zWH1xSnmmTZTQzWeATH3cFiVjVX1LlCVXZdxnQvYoek=;
	b=27nqT6gthNSgA/FuzOOdWrmjNI0KdjUWKyNCsshZlKP4CB+vFMkfUeVWiyr3NLmw2/qE
	 Nyii6ZtjynJ7Fckne6GznULT/B1i5xbmb+108HmokY/fV33ImCBCfsyMAz+x6haduvG6q
	 /MbeYUAULFYsQYDoHPsL+Y8lnccCtfBS05d96ERKJzhJ42ucilw2kylVbgn+ipMkara+d
	 WYsaCP4ljPJoXokxOQMybegzwNua+C8pDrI145/bX9mGIGuqGis3V/+3QCI74p0Bd+Vvy
	 TE/d6OcEEpMAXb7klS/6f1K2+Sj7z5friqD/tNIUad4KMXaWPeQR5vWivM9tzR5QLIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25F6D1F000DC;
	Sun, 27 Dec 2026 10:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798366354;
	bh=zWH1xSnmmTZTQzWeATH3cFiVjVX1LlCVXZdxnQvYoek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mUfio+EBMIxLWsAQIo2MkmC3F8dUSth/w7w6d28YpJaKntlWcR2n3sz41CkHlbjZS
	 WUGHMtkoJd0enpKdBNsw7DUqMQUQBmdT73tLIw+7MXOOFdHVBlr69TPCSUgCXU9XV/
	 qfhYlFVuNdcFFo23uYkx947tmnzCcZj2fy9L1ya68rx8Y964+Uxi2VQ+NhSZACe5PA
	 E8CfNW62YrSEnY5+v1BT0UfySlzryJAnma1vG1Gj1gbz1CN3UxXuR46YznWqnkxF6q
	 bep+vGRX0cp2yUzNUqCWARwUKKpyCnabC1EyObf0Pt4t1JK0ZZyovugS3JrgQY7T34
	 rIMspGGswEK0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3AF05803F;
	Sun, 27 Dec 2026 10:12:32 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sun, 27 Dec 2026 10:12:22 +0000
Subject: [PATCH net-next v3 2/4] net: bridge: mdb: notify switchdev only on
 membership changes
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
Message-Id: <20261227-mdb-pair-v3-2-689979a9b9e6@wizle.tech>
References: <20261227-mdb-pair-v3-0-689979a9b9e6@wizle.tech>
In-Reply-To: <20261227-mdb-pair-v3-0-689979a9b9e6@wizle.tech>
To: Jiri Pirko <jiri@resnulli.us>, Ivan Vecera <ivecera@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org
Cc: netdev@vger.kernel.org, bridge@lists.linux.dev, 
 linux-doc@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
 Ido Schimmel <idosch@nvidia.com>, Vladimir Oltean <olteanv@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, 
 =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798366349; l=4990;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=uH8lCPck4cd9pHVlvxZEKPD6T+baQwgQE/JH1CRZzC0=;
 b=Wk+qtunHLQJUYaqfIKLb5CZlRxCfxA3i4jk9oPnU4vGpa+FZhXwppC+1GMILVo3kRo2tZd+Z2
 9k/OXGQv3eGByxE2kdxyZ5pIaIGDA80jeqM/8xWcnTYlMEcNV3SmDJg
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 8bit

From: Anatoliy Oleinikov <admin@wizle.tech>

The bridge notifies switchdev of a port group not only when it is created,
but also when its state changes: when an IGMPv3 or MLDv2 report changes
its sources or filter mode, when its group timer turns it to INCLUDE and
when its (S, G) entry is blocked or unblocked. The MDB object carries
nothing of that state, so each of these reaches the driver as one more
addition of the same MAC address and VID, while the deletion comes once.

DSA counts the additions on its CPU ports and DSA links, so an entry of a
DSA link that was added more often than deleted stays there for good.

Send these changes to user space alone, as is already done for the
offload flags, and rename br_mdb_flag_change_notify(), which now serves
more than the flags.

A replace through netlink still notifies switchdev. It clears the offload
flags of the port group, and the repeated addition retries an offload
that had failed, which mlxsw relies on. The repeated addition has the
cookie of the first one, so it can be told from a new membership.

Suggested-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 net/bridge/br_mdb.c       | 9 ++++++---
 net/bridge/br_multicast.c | 8 ++++----
 net/bridge/br_private.h   | 4 ++--
 net/bridge/br_switchdev.c | 2 +-
 4 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/net/bridge/br_mdb.c b/net/bridge/br_mdb.c
index ab5020905..1c57b45b6 100644
--- a/net/bridge/br_mdb.c
+++ b/net/bridge/br_mdb.c
@@ -555,9 +555,12 @@ void br_mdb_notify(struct net_device *dev,
 	__br_mdb_notify(dev, mp, pg, type, true);
 }
 
-void br_mdb_flag_change_notify(struct net_device *dev,
-			       struct net_bridge_mdb_entry *mp,
-			       struct net_bridge_port_group *pg)
+/* For a change of an entry that switchdev already knows: its MDB object only
+ * says that the host or a port is in the group, so tell user space alone.
+ */
+void br_mdb_change_notify(struct net_device *dev,
+			  struct net_bridge_mdb_entry *mp,
+			  struct net_bridge_port_group *pg)
 {
 	__br_mdb_notify(dev, mp, pg, RTM_NEWMDB, false);
 }
diff --git a/net/bridge/br_multicast.c b/net/bridge/br_multicast.c
index d2f1a7dbe..4a6317cdd 100644
--- a/net/bridge/br_multicast.c
+++ b/net/bridge/br_multicast.c
@@ -625,7 +625,7 @@ static void br_multicast_fwd_src_handle(struct net_bridge_group_src *src)
 		sg_mp = br_mdb_ip_get(src->br, &sg_key.addr);
 		if (!sg_mp)
 			return;
-		br_mdb_notify(src->br->dev, sg_mp, sg, RTM_NEWMDB);
+		br_mdb_change_notify(src->br->dev, sg_mp, sg);
 	}
 }
 
@@ -922,7 +922,7 @@ static void br_multicast_port_group_expired(struct timer_list *t)
 
 		if (WARN_ON(!mp))
 			goto out;
-		br_mdb_notify(br->dev, mp, pg, RTM_NEWMDB);
+		br_mdb_change_notify(br->dev, mp, pg);
 	}
 out:
 	spin_unlock(&br->multicast_lock);
@@ -3097,7 +3097,7 @@ static int br_ip4_multicast_igmp3_report(struct net_bridge_mcast *brmctx,
 			break;
 		}
 		if (changed)
-			br_mdb_notify(brmctx->br->dev, mdst, pg, RTM_NEWMDB);
+			br_mdb_change_notify(brmctx->br->dev, mdst, pg);
 unlock_continue:
 		spin_unlock(&brmctx->br->multicast_lock);
 	}
@@ -3239,7 +3239,7 @@ static int br_ip6_multicast_mld2_report(struct net_bridge_mcast *brmctx,
 			break;
 		}
 		if (changed)
-			br_mdb_notify(brmctx->br->dev, mdst, pg, RTM_NEWMDB);
+			br_mdb_change_notify(brmctx->br->dev, mdst, pg);
 unlock_continue:
 		spin_unlock(&brmctx->br->multicast_lock);
 	}
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 2343e9ac4..36ab5041b 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1165,8 +1165,8 @@ int br_mdb_hash_init(struct net_bridge *br);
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
index 0dc1edc35..686ec4a6e 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -539,7 +539,7 @@ static void br_switchdev_mdb_complete(struct net_device *dev, int err, void *pri
 		old_flags = p->flags;
 		br_multicast_set_pg_offload_flags(p, !err);
 		if (br_mdb_should_notify(br, old_flags ^ p->flags))
-			br_mdb_flag_change_notify(br->dev, mp, p);
+			br_mdb_change_notify(br->dev, mp, p);
 	}
 out:
 	spin_unlock_bh(&br->multicast_lock);

-- 
2.47.3


