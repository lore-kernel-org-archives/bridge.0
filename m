Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760973;
	b=AUMTBFHXVeN+YQXhJskThtvv+UEsSC//QeSzkd/RW+jzUMWRkbxS+gltzQj5sOcaFtLf
	 wvcYyH0M2hrMMOzLmXnMGs8o+Oicrs+WvQFNx4HFqmE9+MWUnNiDJ2sqrp6oxuJZnJ9Wq
	 LVIJUKT2li2bx1qlA3uKpLBMiBjbGSlMyDIZsUEQ95e7NJmhplHvKL99mRvaQYPqB6CxW
	 +qJV+eL0YDzs38druygAI7x5vbgqLmYhGKxqaqQJcIymyfKx4zhrHFaLbOqrvqrNyGg9S
	 LWDeX1MDYCCbimnoXYRQQ5SUORkAMpJSwsQLrf7X82mYrFYGbOLbRYDNn5ZpDuxz+uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760973;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SMtboios5KLSKSAfuUOp4LLYyNtbxREsSUvgX00gwno=;
	b=yxxzgRfIJosNWWpgouE8hhsJl+fA23RJ6ZcV5ZChpx9CVL1xq1qYi8eV/VfrKqyWn8Gz
	 PHoVM+ymiO2I4wZ4dQrkX390AOiQObJse8Iss36bGG9xA7JNfPqxR89j1dGFQQV3b0zOz
	 QtOgU5t4GC2soWKIhoiFqK8D9NDcFj9I7HWGslO/dqaAUDd7nmcJqwqnc0SpTS0Q/5vuS
	 gCkBS0HgeFN4r476fwzpFlv2OE1hx96GzIZcbHlaQva+1QPO3rghxQYIS780/1eUfB7VI
	 Q35Ys6TT3A+I84MGgpy99IXgMC5P5lTLqC6rxS831YSWd8+NoDiVLZk/+NZDytYEwHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+WyjWe3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175C2606A33E;
	Tue,  8 Dec 2026 20:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+WyjWe3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796760972;
	b=3P+dCATbfS/T9Pp9y3G5dFLS8q/XVNCfEnEul732+HZ/6YuYy8RHNTqMMbG5J7CTSYxv
	 hYNFyI1TcT7i7gZhxhlKJbu+HGpdcOa7Dz3fcRhf2fFN+eHDhT8PcL62/gK2Tk+D2wk/Y
	 da0WQCgNkfYvAniwLSyebi/CPcVBx/OCDN3T8uMoYNjjLSXgdufA2trP9G1q4SQNP3ALF
	 /lZX6vy8EGpcYam5wJCCjcObqH6JuvyXFy6gcGFjcU1rHZwnRDf2J7ZVSK0UZia0xmJuU
	 gHKsDOhNCc7UgbQCZMm90+1Uwmsy42QVZ9/u9nYAE07lM4XRqIZkk3O0M04mg9qXpOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796760972;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SMtboios5KLSKSAfuUOp4LLYyNtbxREsSUvgX00gwno=;
	b=Dt40MR/ywagMbMQUsQyrsstLLFh0KNe5e3lMD8MhE20qzGPLS+OxeTud0A0Majz1r8pL
	 D+s2+xst97gYIIaLdNRK90xGAbzPDVwLkfg8urwdWYIAal/lJViAiOKJIkJk5e+lAsCZz
	 WaJT0AfR47t74QQK8b80VR4EUj0IF+CzuVqkLj8AvuMjSDP9ghDZgj380WffAgUrU/yrV
	 TV/HHDsZBthmp4dIIb5xs6O1fSw8EsINtygfcG/0MBVIEC1L3KyK3nr5yN+SFLtT2p9Wo
	 woGw1B7L24MVvI/BSpUXVDhL7s+DSOlBe5lgu45VB49ogdPgqP3Ojjl9N6eq5Oz/4Ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 361951F00A07;
	Tue,  8 Dec 2026 20:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760972;
	bh=SMtboios5KLSKSAfuUOp4LLYyNtbxREsSUvgX00gwno=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O+WyjWe3M4xkTdK2Je9cdP2/RBroQPGEPNJcxf7pCSsCw4VnbYMUmfLZDe/95nZyk
	 Zy0bsieM4MK5vOQskQfglzk0D8VVw3CA9o+fDE/t7/DJElR91oR2R1uzdoXyYGEAvh
	 9RoR7mSplmAD3oXl0xJbEIDkatCxzqHlKwePtIDfODH6SXcIAIuWMc1BrUJCvteoIu
	 2L5I3Duqc8cuDxcCM7kXgWJHYgqIxky3vkiTuErqcXHy7fQ4G+6+kpdpvG1yJI/pDl
	 VsOWBDg8QvtRt/NKDsbsR5wue0ddqaFLOnInBa4jboP2AHaUInfm/LZGlCe4xCpLmV
	 z/xzmbZ4Iw25A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC5965153F;
	Tue,  8 Dec 2026 20:16:11 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 08 Dec 2026 20:16:11 +0000
Subject: [PATCH net-next 4/4] net: dsa: count the MDB entries of user ports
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
Message-Id: <20261208-mdb-pair-v1-4-eb19e70f21de@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796760969; l=3875;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=NcaKYvBFxU+lFiH3fjD0jNSI3RiaTe1ALNRiLrg8fkM=;
 b=lek4GAUCKkXH1byNJEZo1ZKzi/bDpKC2uURBMTkXGlhR/yxvlyJcjr95rJgAmo+PVOHMrW91H
 LwuBT/wECzRAdv/Ey4Jf+YrvMipbB/+G/Ko6pJa/nrk0I3ARz8ia0Vz
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

IP groups that map to the same MAC address reach a port as additions of
the same MDB entry, one for each group. DSA counts the entries of CPU and
DSA ports, but passes those of user ports straight to the driver, so the
deletion of one group removes the entry from the port while another
group still needs it, and the switch stops forwarding that group there.

Count the entries of user ports too. The bridge notifies switchdev of
each group joined and left, and replays them all when a port joins or
leaves, so the additions and deletions pair up. An entry whose addition
the driver refused is not counted, and its deletion on a user port
returns -EOPNOTSUPP, as it is not offloaded there. An entry the driver
fails to delete from a user port is dropped all the same: the bridge
does not retry the deletion, and the entry kept would hide later
additions from the driver.

Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 Documentation/networking/dsa/dsa.rst |  4 +++-
 net/dsa/switch.c                     | 27 +++++++++------------------
 2 files changed, 12 insertions(+), 19 deletions(-)

diff --git a/Documentation/networking/dsa/dsa.rst b/Documentation/networking/dsa/dsa.rst
index 7edfdd555..ab3462496 100644
--- a/Documentation/networking/dsa/dsa.rst
+++ b/Documentation/networking/dsa/dsa.rst
@@ -1013,7 +1013,9 @@ Bridge VLAN filtering
 - ``port_mdb_add``: bridge layer function invoked when the bridge wants to install
   a multicast database entry. The switch hardware should be programmed with the
   specified address in the specified VLAN ID in the forwarding database
-  associated with this VLAN ID.
+  associated with this VLAN ID. DSA counts the entries of every port, so that
+  IP groups which map to the same address install it once and remove it with
+  the last of them.
 
 - ``port_mdb_del``: bridge layer function invoked when the bridge wants to remove a
   multicast database entry, the switch hardware should be programmed to delete
diff --git a/net/dsa/switch.c b/net/dsa/switch.c
index e9bef66fe..5e06150c6 100644
--- a/net/dsa/switch.c
+++ b/net/dsa/switch.c
@@ -173,14 +173,9 @@ static int dsa_port_do_mdb_add(struct dsa_port *dp,
 	int port = dp->index;
 	int err = 0;
 
-	/* No need to bother with refcounting for user ports */
-	if (!(dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))) {
-		err = ds->ops->port_mdb_add(ds, port, mdb, db);
-		trace_dsa_mdb_add_hw(dp, mdb->addr, mdb->vid, &db, err);
-
-		return err;
-	}
-
+	/* Counted on user ports too: IP groups that share a MAC address each
+	 * add it.
+	 */
 	mutex_lock(&dp->addr_lists_lock);
 
 	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
@@ -225,20 +220,13 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
 	int port = dp->index;
 	int err = 0;
 
-	/* No need to bother with refcounting for user ports */
-	if (!(dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))) {
-		err = ds->ops->port_mdb_del(ds, port, mdb, db);
-		trace_dsa_mdb_del_hw(dp, mdb->addr, mdb->vid, &db, err);
-
-		return err;
-	}
-
 	mutex_lock(&dp->addr_lists_lock);
 
 	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
 	if (!a) {
 		trace_dsa_mdb_del_not_found(dp, mdb->addr, mdb->vid, &db);
-		err = -ENOENT;
+		/* The driver may have refused to offload it to a user port */
+		err = dsa_port_is_user(dp) ? -EOPNOTSUPP : -ENOENT;
 		goto out;
 	}
 
@@ -250,7 +238,10 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
 
 	err = ds->ops->port_mdb_del(ds, port, mdb, db);
 	trace_dsa_mdb_del_hw(dp, mdb->addr, mdb->vid, &db, err);
-	if (err) {
+	/* The bridge does not retry a deletion from a user port, and the entry
+	 * kept would hide its later additions from the driver.
+	 */
+	if (err && !dsa_port_is_user(dp)) {
 		refcount_set(&a->refcount, 1);
 		goto out;
 	}

-- 
2.39.5


