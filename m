Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126398;
	b=OmC+ATpAIvC01PTPT2THY0YNdnesxrei0mQZ6Rd3c5NGALabSjdpPpieWi8YLqWc3v/O
	 986ULKTjhvIJFo1wh/D9LTC7sMQMw0PxB1tAggJIQORB4neGa2lwtV7Ac4wXBzxGgpu34
	 cxv/ZlBVwcBR+84oxV1NohHbELxsMXOwGWcpnmyKFucAQQ8YPJEsy8j1AhOpbyDIR1o6w
	 IApn6wusScEvpF+vyZgv94UloNEDwXZ8HxiKtnbnClsImDUenVYBkKdQMm1vXVs5j/7u3
	 qauWz/jcXFZC0r0J9DUA4YKz4j7fFouPEv4ZdU4jp0QCDAqfR7wm/zAuZiiNYBUy5lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=WwZyZjbicmpp/PCIz9QLxs0afpIcVzgAl0+TwZZk4Gc=;
	b=OO4eP6qUAX6byxgsLgMMesrfxKQZbcAS7y9cxAoGauk6EfH0uo47wHox+7SLr+BfDsjU
	 ol9YkKHAVmufmOWMy7NIyABIpzH4KpiBVHr//aWbyqZ7w3ndSWmpffHCdJLfW7wDRGIpZ
	 OOh4JdImAgjtkK8KNx8842+UGdvhhVBzopI5krktpH4DE6RWCccUhoE/BDEKyMj0VKlAB
	 v5U1xlxyDfr3bMpv+jLzsSDCpCVWpryL8DIUWorAKq2WFnOJcHzBuu22Jtt6+XMY+9Agn
	 qDPGohoCbKCY0crZTug6rzR5yaORKOz0U7q46QzuR0HYVtORAzpaeBfR5uODhArzCDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IeGh7DoX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F44D606A334
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F44D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IeGh7DoX
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8A8C620284D;
	Tue, 01 Dec 2026 12:59:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WwZyZjbicmpp/PCIz9QLxs0afpIcVzgAl0+TwZZk4Gc=;
	b=IeGh7DoXTJrk/IdSCBkaLlnqbgGgLmG5jrI+enkM7FnC/GdwcOb1ufcVdtslOfASWrmQ2a
	iijTr/vVAq7quTB+a22i8/Ro+Jc80BI2LQyPxPK8rehD3mk86TozMknN87i6ldYs13hWKc
	uJwifFQ4vuvB6zST8suiEqjaIPsKcFvIxkrmldWiBuRhhpD71QHFJEejXUf5H7UXnwUOxk
	xkHmBZtYAQaD6LXsgLTv/7C5HGHZWgSqgelXHTT+WbBNh4cqNFW8TSJB3xEJz1o4TxIeqH
	TIhOPQ/v8uRWTYBVkZnkxjORrmsjC6am9wQjHsjoauhWlZu++WWn4dfm6jVUMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WwZyZjbicmpp/PCIz9QLxs0afpIcVzgAl0+TwZZk4Gc=;
	b=LIuY2+hdw+MQHPE1yquPy/BtldiEP2SUXzzdFE//ZshuC/lm5PplJByEUcN8OQBAV2t8JE
	4XARY3Glwr60MAY/JD3kb1B+GwfMKMJbo/P6+mPBHuUzHqLuAaW2+9CeSeQcINv9wG3UPE
	WmmPpdSyN51gN/RiZTMstGIfYVLz75w7hOqO+Ym40EGOSUMCXED6PhC5Gkyb+wtkH1Dnoe
	KUOZCzTRIwucWRBcE7hR8ZrZ6WBDMRutB7SCc9iRLztwbR+ICqcIV5epBVlz9nkuHDCdDO
	BNYVy0pP8xXwzVxFAgSnIkxpj12KGWR6dXUeuc1WXYbucSQmwsJCZqUmVjkIRQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126392; a=rsa-sha256;
	cv=none;
	b=JWlmBLnDLi2GQ3UFCxH8a2ze6QfT41rr61YhdlDtdLQiHcLYuuF09hmZuKM3MciRjTBS/l
	Uw14q6RnOzefHLDCOyjFKYHHJ2tIQcLdTMs7UUynke9cg/RUMZftb8wGDoFoSxCYSs4Awv
	Cb9mli+BSx0B9LmSx07mGZWhiCNs27gWVmSn9cGFMnRjC1VOcZMFRKMYSlI6Ht6nVCN6ZH
	iaLgyfa3e8jHvnFl6bYPia5V3cTPwNSNRaib3VFo8tiFF5OgxO0us+5cMMl/CTNfXZJv7J
	+TMvOL3Ta601SPyeyAGR1hl2K3mA70JluZZRv3QWtA+I8dLK8gawqnnkrAhUjg==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 3F11E3815D5; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 12:59:49 +0100
Subject: [PATCH net-next v2 6/7] net: dsa: microchip: ksz9477: refuse
 FDB/MDB entries for trapped groups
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
Message-Id: <20261201-ksz-stp-link-local-v2-6-5dd1201d67c6@pengutronix.de>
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

Refuse FDB and MDB entries for trapped link-local groups on user ports,
so that they cannot bypass the trap.

On a KSZ9893, an FDB or MDB entry for a trapped group takes precedence
over the reserved multicast table. With an MDB entry for
01:80:C2:00:00:0E on lan2, the switch forwarded these frames from lan1
to lan2, although group_fwd_mask did not allow it. With a host FDB
entry for 01:80:C2:00:00:00, a Blocking port no longer passed BPDUs to
the CPU.

On the CPU and DSA ports, accept such entries without writing them, as
the trap already sends these frames to the CPU. LAN937x uses the same
code.

Until the next patch, "report the trapped link-local groups", frames to
a group with a refused entry are not forwarded between switch ports.
So this patch has no Fixes tag and must not be backported without it.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- Update the bitmap group by group, so that it matches the table if a
  later group fails (sashiko).
- Commit message: name LAN937x (sashiko).
- Commit message: say why there is no Fixes tag (sashiko).
- Rename ksz9477_link_local_entry_err() to ..._entry_ret(). Its comment
  gives the trap as the reason to accept entries on the CPU and DSA
  ports.
---
 drivers/net/dsa/microchip/ksz9477.c    | 46 ++++++++++++++++++++++++++++++++++
 drivers/net/dsa/microchip/ksz_common.h |  2 ++
 2 files changed, 48 insertions(+)

diff --git a/drivers/net/dsa/microchip/ksz9477.c b/drivers/net/dsa/microchip/ksz9477.c
index 2b563e44945413b95941776146b05399cda11ab8..095830fb5273ed4164af7955a5485290bf1e9c6e 100644
--- a/drivers/net/dsa/microchip/ksz9477.c
+++ b/drivers/net/dsa/microchip/ksz9477.c
@@ -768,6 +768,19 @@ int ksz9477_port_vlan_del(struct dsa_switch *ds, int port,
 	return 0;
 }
 
+static bool ksz9477_link_local_is_trapped(struct ksz_device *dev,
+					  const unsigned char *addr)
+{
+	return is_link_local_ether_addr(addr) &&
+	       (dev->link_local_to_cpu & BIT(addr[5]));
+}
+
+/* The trap already sends these frames to the CPU */
+static int ksz9477_link_local_entry_ret(struct dsa_switch *ds, int port)
+{
+	return dsa_is_user_port(ds, port) ? -EOPNOTSUPP : 0;
+}
+
 int ksz9477_fdb_add(struct dsa_switch *ds, int port,
 		    const unsigned char *addr, u16 vid, struct dsa_db db)
 {
@@ -776,6 +789,9 @@ int ksz9477_fdb_add(struct dsa_switch *ds, int port,
 	u32 data;
 	int ret = 0;
 
+	if (ksz9477_link_local_is_trapped(dev, addr))
+		return ksz9477_link_local_entry_ret(ds, port);
+
 	mutex_lock(&dev->alu_mutex);
 
 	/* find any entry with mac & vid */
@@ -840,6 +856,10 @@ int ksz9477_fdb_del(struct dsa_switch *ds, int port,
 	u32 data;
 	int ret = 0;
 
+	/* never written, see ksz9477_link_local_entry_ret() */
+	if (ksz9477_link_local_is_trapped(dev, addr))
+		return 0;
+
 	mutex_lock(&dev->alu_mutex);
 
 	/* read any entry with mac & vid */
@@ -989,6 +1009,9 @@ int ksz9477_mdb_add(struct dsa_switch *ds, int port,
 	u32 mac_hi, mac_lo;
 	int err = 0;
 
+	if (ksz9477_link_local_is_trapped(dev, mdb->addr))
+		return ksz9477_link_local_entry_ret(ds, port);
+
 	shifts = dev->info->shifts;
 	masks = dev->info->masks;
 
@@ -1069,6 +1092,10 @@ int ksz9477_mdb_del(struct dsa_switch *ds, int port,
 	int index;
 	u32 data;
 
+	/* never written, see ksz9477_link_local_entry_ret() */
+	if (ksz9477_link_local_is_trapped(dev, mdb->addr))
+		return 0;
+
 	shifts = dev->info->shifts;
 	masks = dev->info->masks;
 
@@ -1554,6 +1581,16 @@ static void ksz9477_config_cpu_port(struct dsa_switch *ds)
 
 static u8 reserved_mcast_map[RESV_MCAST_CNT] = { 0, 1, 3, 16, 32, 33, 2, 17 };
 
+/* Link-local addresses (bit X: 01:80:C2:00:00:0X) of each entry of the
+ * reserved multicast table, indexed like reserved_mcast_map.
+ */
+static const u16 ksz9477_resv_mcast_link_local[RESV_MCAST_CNT] = {
+	[0] = BIT(0),			/* STP BPDUs */
+	[1] = BIT(1),			/* MAC control (e.g. PAUSE), dropped */
+	[2] = BIT(3),			/* 802.1X (EAPOL) */
+	[6] = BIT(2) | GENMASK(15, 4),	/* LACP, LLDP and others */
+};
+
 int ksz9477_enable_stp_addr(struct ksz_device *dev)
 {
 	u8 i, ports, update;
@@ -1563,6 +1600,7 @@ int ksz9477_enable_stp_addr(struct ksz_device *dev)
 	int ret;
 
 	masks = dev->info->masks;
+	dev->link_local_to_cpu = 0;
 
 	/* Enable Reserved multicast table */
 	ksz_cfg(dev, REG_SW_LUE_CTRL_0, SW_RESV_MCAST_ENABLE, true);
@@ -1648,6 +1686,14 @@ int ksz9477_enable_stp_addr(struct ksz_device *dev)
 			if (ret < 0)
 				return ret;
 		}
+
+		/* Record entry i only after it is written, so that the bitmap
+		 * matches the switch if a later write fails.
+		 */
+		if (update == BIT(dev->cpu_port)) {
+			dev->link_local_to_cpu |=
+				ksz9477_resv_mcast_link_local[i];
+		}
 	}
 
 	return 0;
diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index 8819670cbb053eeb73ea4a7685303d9849bd6efb..7b96d110b1f64f4226ee7a371da38cd7e5b3767a 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -243,6 +243,8 @@ struct ksz_device {
 	u16 mirror_rx;
 	u16 mirror_tx;
 	u16 port_mask;
+	/* link-local groups sent to the CPU only, bit X: 01:80:C2:00:00:0X */
+	u16 link_local_to_cpu;
 	struct mutex lock_irq;		/* IRQ Access */
 	struct ksz_irq girq;
 	struct ksz_ptp_data ptp_data;

-- 
2.47.3

