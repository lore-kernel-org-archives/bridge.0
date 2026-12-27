Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798366237;
	b=fbxA0TrTa1IFzKx+qriWevgK4uERv6XxVtWBHVb3r2B9SZ6mMlhLjPd9/oZtfODvQmyn
	 eqoKHD68+qjuxj5iDzXzvgX9P1Lw7pcOov1+ilgscQsxul5hPG03V9jv+Z+omiC14FKZF
	 bdPmyKgBRy3Bu8jD0zN+mdghny1J6r7mXxK+jo9PBtKOibGSpxqAd47bn89jTkuVAThUJ
	 By6TLZF5I57mTUfJDNsY+AIjHfNPiWtFaWceRCGJ6EdpwbRJZS+8bF3kGLkeiC/OMxTtR
	 gKuOVS3A4lw4fvph9+/W6v8+cqVFWknyEEBnczqmyrVhvkR2Hv7sth9NM7WpKgdrKxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366237;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NmdgizELoUS5Jjes34p7kFy1oAVyMdCxgcCVuakEfBw=;
	b=nP1MWreTBZQU0a3beLtrGgGpTZanPKhWSf+kR8e6DUIKf8zad9rNVhZ6aqJpn0/1uhkr
	 TF1r5oFe3amJT5SI2wyq48aNFfIsvJk/lEVKFoJKeJWDWPg8DbGo4jXslvlvmA7LRVx2A
	 UkFFQN2xlMAe14G2pOwL8rV54m+nKl2wJ+5dYLYvO7JR+0f2Rmt32Q7+ks1IVEsPMbsyq
	 rmWy3JCrXNF1biKA8Hz9irpyzNA68eFF0wuPLTlSISNkxx7vbMvDbnX9DBuyVvoPOBc+d
	 R9bJkTeZZcienof8u52f7QDZFc5IzxXqhyXc1zw4Wsdtnlv9tlTxVs/1mPNckObxjqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwIBbIYt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B09606A31A;
	Sun, 27 Dec 2026 10:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwIBbIYt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798366236;
	b=n848d3a1NlrpcTOJJjK8+15707/MmEgG38GM6MPyLPLRph7U8cc2z6RbkDS8JPoL7n1C
	 AHkdVzvSiIisacwlbhfAKzB3gYlBASF10z1NwrzsnZ+/30cmztKzpq3Ic15KKiXzNXKUA
	 SIJzG0PFanoZ7Llm5hhzt/vJMWEydncJGySFyWk5aW9Nn3+VSsxO2hvzI1EHa0hV/OiRF
	 +pDNKldOzXBL4I+rLbxbfUpBS7vPevhvDmGkQLMcAebV3pDMmp64EuSwC8PJs17ter3bL
	 WcjBOqWBWEnfDGXrgzNEZe3ODorAHWSX2dpZnKAVQEpK7X4KPNITc99BubQdYrHCKsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798366236;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NmdgizELoUS5Jjes34p7kFy1oAVyMdCxgcCVuakEfBw=;
	b=Rg92iwWJN4lBeGJP5U8PMDovgtEvl2WpVR/1pOy/rvInuvR9I9BsKFh3zRWTMP0013f4
	 KsLO1u2Wfte9feyHd8RqAJs/pYfbN5rHX4IPNrWQszYMDm+1VAkt1L86GOGSWDZ3otcZg
	 OM0rzm11Jc/6qNwbaDoCwZ6dB48aVqnilcKwlGc9pZxfGzS3c8q1Uh1/A4BKcf9f+kE73
	 C388Yq6/U1PtyqV0/GHXIeXMwtIr0XwZXVeFsW+oxqeWVShPHEXd3MqJfGHHSYruDasfp
	 rFDL8JppI8oKcFaBRuzH8JuLG7n7YqsNlDTmKrU9Rbp4EwLgNxpRpiw/FO0KH0FeKPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0CAF61F000D9;
	Sun, 27 Dec 2026 10:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798366236;
	bh=NmdgizELoUS5Jjes34p7kFy1oAVyMdCxgcCVuakEfBw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HwIBbIYteD7tdWMg2K9dTSG9+xvqEKosOIaTGja6HkZx7C7vg2dedYClHXCbk6HQF
	 dqL+z7hFvRJZtkPRXMLEMMwh7nKi3qpcKvaHqv5oiSCUyWZZ1Mwoi0qmUt3aPGCcpj
	 RTYygXc3g3dylxCRyCwbC9xr+8w8HB4Jq0FTKAoxppIFXcDr6W/SpLyc6LXWj/XIdi
	 XqlDhhWoW+G0Dgyymi8w+Hb7oOS36TAXwM2pKl1wcbc7yzJ9KTKVHodnov16MlfGQC
	 mP3X+CWSs8slRDC0g9FYN9J4h8eRqhOQ1zHymNXa//djgeGkJlZVQPZanrcS4uwl7H
	 YL/4iuD+fK+oQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EDD758031;
	Sun, 27 Dec 2026 10:10:35 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sun, 27 Dec 2026 10:10:33 +0000
Subject: [PATCH net] net: bridge: switchdev: continue MDB deletion replay
 on error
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
Message-Id: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
X-B4-Tracking: v=1; b=H4sIABjkMGsC/yWM0QrCMAxFf2Xk2aANOMVfER/SNHORrY52E2Xs3
 2318RzOvStkTaYZLs0KSV+W7RkLuF0D0nO8K1ooDHSg1hGdcAwegw6YdBr4g+7ozyIdU0sOymh
 K2tn7d3iFqDPc/jIv/qEy16uaec6KPnGUvqoS7ke2CNv2BSLjvi2SAAAA
X-Change-ID: 20261227-mdb-del-replay-15b8ccfa2621
To: Nikolay Aleksandrov <razor@blackwall.org>, 
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org, 
 Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798366234; l=3427;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=HBFPqKTqCnROfzJejKqcGXscZRLSvxvYrL7UGI/nQYk=;
 b=a8A6s/+xcbspAd3b4lCWM+1ha0Sx3opbzxNjg4CO6n+9khkGErYUVZhuxCNBI0xK4iuu5Ykag
 8PU8ZgTIvncB2fgOQQq8W8HVYILi/4xBDY/8Di3tRKsEcclwxCalE/A
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

When a port stops offloading the bridge, br_switchdev_mdb_replay() replays
the deletion of its port groups and of the host joins to its driver. The
replay stops at the first deletion that fails, and delivers none if it
runs out of memory while it collects them. The port leaves all the same,
as nbp_switchdev_unsync_objs() has no use for the error, so the driver
keeps every entry after the failed one, and nobody deletes them later. On
DSA these also hold references on the entries of the CPU port and of the
DSA links, which then outlive the last member of the group.

Stopping makes sense for additions, where the error fails the offload.
There is nothing to refuse in a deletion, so go on past the ones that
fail, deliver what was collected before an allocation failed, and return
the first error at the end.

Fixes: 7e8c18586daf ("net: bridge: allow the switchdev replay functions to be called for deletion")
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
This was a part of patch 2 of the mdb-pair series [1]. The other part,
the replay with multicast snooping disabled, is dropped: Nikolay
Aleksandrov pointed out that it breaks lan966x and mlxsw.

[1] https://lore.kernel.org/netdev/20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech/
---
 net/bridge/br_switchdev.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 10f3aea6a..dafde15d3 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -703,7 +703,7 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
 	struct net_bridge *br;
 	unsigned long action;
 	LIST_HEAD(mdb_list);
-	int err = 0;
+	int err = 0, ret;
 
 	ASSERT_RTNL();
 
@@ -740,10 +740,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
 			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
 							 SWITCHDEV_OBJ_ID_HOST_MDB,
 							 mp, br_dev);
-			if (err) {
-				spin_unlock_bh(&br->multicast_lock);
-				goto out_free_mdb;
-			}
+			if (err)
+				goto out_unlock;
 		}
 
 		for (pp = &mp->ports; (p = mlock_dereference(*pp, br)) != NULL;
@@ -754,23 +752,30 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
 			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
 							 SWITCHDEV_OBJ_ID_PORT_MDB,
 							 mp, dev);
-			if (err) {
-				spin_unlock_bh(&br->multicast_lock);
-				goto out_free_mdb;
-			}
+			if (err)
+				goto out_unlock;
 		}
 	}
 
+out_unlock:
 	spin_unlock_bh(&br->multicast_lock);
 
+	/* A failed addition fails the replay. A deletion cannot be refused and
+	 * is not retried, so deliver as many of them as possible.
+	 */
+	if (err && adding)
+		goto out_free_mdb;
+
 	list_for_each_entry(obj, &mdb_list, list) {
-		err = br_switchdev_mdb_replay_one(nb, dev,
+		ret = br_switchdev_mdb_replay_one(nb, dev,
 						  SWITCHDEV_OBJ_PORT_MDB(obj),
 						  action, ctx, extack);
-		if (err == -EOPNOTSUPP)
-			err = 0;
-		if (err)
-			goto out_free_mdb;
+		if (!ret || ret == -EOPNOTSUPP)
+			continue;
+		if (!err)
+			err = ret;
+		if (adding)
+			break;
 	}
 
 out_free_mdb:

---
base-commit: 9b5851b2827ebc361426082874a1d274aa989799
change-id: 20261227-mdb-del-replay-15b8ccfa2621

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


