Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126399;
	b=MgInwh4hqP7u02NW/2jf2T/kJTexG1HbRx35dlybZi/dPHpi92DaoPznPjLHCzwri7BJ
	 x5v94HiUoC8WV6HoTBS2X4rWejR/P0YojzVTES0Lqxss5E7kVbGiCBwyJIgm/jGDweN0e
	 vHZiJ7EvoK2Ux9mYTp0O+koLmszoeW70DyAmzk69w+uhbF2teP8BXPBL1PqtuJwWx2IfQ
	 uWQOm1T5uMpIB78l1m1u2A+P1FljC2lop3hrQ8+BRvPUsDrHC5d+lh+sZXEioHee4LB2V
	 hmDXEzLqcR1HQEURAOZis+gm3sDix5y2YGviqDc0X/2P+E5xm7pw8+dXE8r778M7K7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=z7ZTqedXwTg4aQ4F9XfUo+w/NDQz/zz1jdFCNEDI+8M=;
	b=4dljw/5hoOhT9B9kCviM7XLps05L3ByKpZcQCXvXaMH966lAv+vmqMPQO0+KLXCyPoM5
	 Ey/2QTG7xhFwFHSzj/vzU9SRKv6Ywtpgtj5QNtGWxXUMAJhqej9ImdVTiOV7U64zBmPZX
	 zyQRWlgR0zqKN0P6A6Wo39Y1TcO1GuOmXKjpg6h9YFT5RDhXTaj9A7kyX9xgqHq8owxw5
	 ctg4ov0tF6jCMwlLQlIFXaYavW+lIJTCX+qmyOoynHNGoIpxB+zDVOUuZO1gB04a22EuG
	 23JLe5FAlv1VhWVQzxr0DHHgCK6c2bbFAwrbYYAObmBCScC97mcim1hWHeWtL6Y/oVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K5gwbI7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4A9606A6A3
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4A9606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K5gwbI7+
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7C7A42020B9;
	Tue, 01 Dec 2026 12:59:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=z7ZTqedXwTg4aQ4F9XfUo+w/NDQz/zz1jdFCNEDI+8M=;
	b=K5gwbI7+bw0ady2aOj1C+nZe2jnJ6LX4lgKxZKaM/lEaAgoThJCgfYwG0Oz8QnSV4QWtRa
	5lM9RV8reugssfwXz3l++4jyQ7feefXFnbdaFsOP1E0Cd6AkZdo0YdyQiMa5qY7TJ5vKSj
	5LcDBCUIjxLx6OJKbI5Rx+g2GOscV6FSfJxpGoLE+G5b6n/cKMILt83sosEnRVBmPqjueQ
	rlyU3+uR4vU5aaENHqlIK6opf1qsN5UA2/cUArnaX+lAs0VPOQhTclwgQs70dOKSvRY+SL
	Dwbb7JEGlEFm9qkkmmxD3Y6fQlJYFRc+AUWBxOhB9e/eDmEsCjEzwtTOBbse/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=z7ZTqedXwTg4aQ4F9XfUo+w/NDQz/zz1jdFCNEDI+8M=;
	b=E1GcFXN4c5+uqJj1ZsnTgrj+AytuppzpMVyR7zvvP3GKfcJ1yky6mQnqWToJUio+B789LR
	16/wDlngXBOaheOT5Q1xhJoc/a+5K8CtU8p88jrh3rjVVQ7r2HAmFEKRbf5t3xxFB2c8kM
	T95rnC39q6DBvdJWVI0XOTB9EqXANBnLyyv44tr/AJFIhMgZLC1ganDeiDVWxIRbgizy8h
	ZLMzEjisr8/WACeChKs0S/WcKUxc4+I/0yTL1Hf7xNgMQXqyWYOVCMVPkK9ejuWJUMi885
	JXU7z+GE3XkWchhPWlaKicADcKmDZw6bxDpP5HYQ/2Yd4xfQpXQjyJPgOI9FHQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126392; a=rsa-sha256;
	cv=none;
	b=IKWT4toED7M4iaE7m7lSJ4n9E5Da25dAW9dHMmKZ1anBrEnJxYd+cC+WJb6SKl847bVVcH
	Yaq7zjkfT60rE90bup0lYeMnS7N+laKhsKPmk/SlDYaDZuATRJzNPr+7mBkDw5fXGDOVAu
	zN1jUtJ6Pvwg7XndCMiiwUk06kZCGaNatc58QLnzrF+AiKYvqXKhxNj/9Z2Nk+1id4MRVX
	NAgdnouoCBW/smtnOB5pSOpXsbxWSel8sbXK1ufZpNFJyFrkSHr63F9c+97ZrDPX0wVYCA
	Hs2LaJDzGeWApatSwJWjtnMoTJ0y216u+36E46eus37bwlyfE61+ns5CyNH4pQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 3D50938116F; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 12:59:48 +0100
Subject: [PATCH net-next v2 5/7] net: dsa: microchip: ksz9477: do not learn
 addresses on the CPU port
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
Message-Id: <20261201-ksz-stp-link-local-v2-5-5dd1201d67c6@pengutronix.de>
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

Do not learn addresses on the CPU port of the KSZ9477 family and
LAN937x. Set ds->assisted_learning_on_cpu_port instead, so that DSA
adds the addresses that the bridge learns on ports outside the switch
as static entries on the CPU port.

The patch "report the trapped link-local groups" lets the bridge
forward some trapped frames in software, for example BPDUs while STP is
off. It sends them back through the CPU port with the original source
address, and a learning CPU port would record the sender there. Frames
from the other switch ports to that sender would then end at the CPU.
I saw this on a KSZ9893.

While a KSZ9477 offloads HSR, the CPU port learns as before, because
DSA adds no entries for HSR ports. HSR and a bridge use the same CPU
port, so it cannot learn for one and not for the other; they are no
longer offloaded at the same time. This combination was already
problematic before this patch: with a bridge on top of hsr0, the CPU
port could learn the ring nodes.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Q: Does a refused HSR join really fall back to software HSR?
A: Not after an earlier HSR offload on that port: ksz9477_hsr_leave()
   does not clear the HSR feature flags that ksz9477_hsr_join() sets, so
   the HSR core still treats forwarding as offloaded. This is older than
   this series, and I did not fix it here.

Q: Why not a static CPU-port entry for the HSR MAC address instead?
A: I cannot test HSR offload, and HSR is not related to this problem.
   That would be a separate change to the HSR offload code.

Changes in v2:
- Turn learning on the CPU port back on while HSR is offloaded
  (sashiko).
- Do not offload HSR and a bridge at the same time.
- Flush what the CPU port learned when HSR offload ends.
---
 drivers/net/dsa/microchip/ksz9477.c      | 49 ++++++++++++++++++++++++++------
 drivers/net/dsa/microchip/ksz_common.c   |  9 ++++++
 drivers/net/dsa/microchip/lan937x_main.c |  9 +-----
 3 files changed, 50 insertions(+), 17 deletions(-)

diff --git a/drivers/net/dsa/microchip/ksz9477.c b/drivers/net/dsa/microchip/ksz9477.c
index 98211d9835734c52f25dcbf7494df45166bcc8da..2b563e44945413b95941776146b05399cda11ab8 100644
--- a/drivers/net/dsa/microchip/ksz9477.c
+++ b/drivers/net/dsa/microchip/ksz9477.c
@@ -1710,7 +1710,6 @@ static int ksz9477_setup(struct dsa_switch *ds)
 	struct ksz_device *dev = ds->priv;
 	u16 storm_mask, storm_rate;
 	struct dsa_port *dp;
-	struct ksz_port *p;
 	const u16 *regs;
 	int ret;
 
@@ -1792,13 +1791,7 @@ static int ksz9477_setup(struct dsa_switch *ds)
 	if (ret < 0)
 		return ret;
 
-	/* Start with learning disabled on standalone user ports, and enabled
-	 * on the CPU port. In lack of other finer mechanisms, learning on the
-	 * CPU port will avoid flooding bridge local addresses on the network
-	 * in some cases.
-	 */
-	p = &dev->ports[dev->cpu_port];
-	p->learning = true;
+	ds->assisted_learning_on_cpu_port = true;
 
 	if (dev->irq > 0) {
 		ret = ksz_girq_setup(dev);
@@ -1897,6 +1890,29 @@ static int ksz9477_tc_cbs_set_cinc(struct ksz_device *dev, int port, u32 val)
  */
 #define KSZ9477_SUPPORTED_HSR_FEATURES (NETIF_F_HW_HSR_DUP | NETIF_F_HW_HSR_FWD)
 
+/* The HSR ports are in no bridge, so DSA adds no static entry for the HSR
+ * MAC address on the CPU port. Let the CPU port learn it while HSR is
+ * offloaded, so that frames to that address are not flooded to the other
+ * ring port.
+ */
+static void ksz9477_hsr_cpu_learning(struct dsa_switch *ds, int port,
+				     bool learning)
+{
+	struct ksz_device *dev = ds->priv;
+	struct ksz_port *p;
+	int cpu_port;
+
+	cpu_port = dsa_upstream_port(ds, port);
+	p = &dev->ports[cpu_port];
+
+	p->learning = learning;
+	ksz_port_stp_state_set(ds, cpu_port, p->stp_state);
+
+	/* Drop what the CPU port learned while HSR was offloaded */
+	if (!learning)
+		ksz9477_flush_dyn_mac_table(ds, cpu_port);
+}
+
 static int ksz9477_hsr_join(struct dsa_switch *ds, int port,
 			    struct net_device *hsr,
 			    struct netlink_ext_ack *extack)
@@ -1937,6 +1953,17 @@ static int ksz9477_hsr_join(struct dsa_switch *ds, int port,
 		return -EOPNOTSUPP;
 	}
 
+	/* The CPU port learns while HSR is offloaded, so it would also learn
+	 * the senders of frames that an offloaded bridge forwards in software.
+	 */
+	dsa_switch_for_each_user_port(hsr_dp, ds) {
+		if (dsa_port_bridge_dev_get(hsr_dp)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "HSR offload not supported while a bridge is offloaded - using software HSR");
+			return -EOPNOTSUPP;
+		}
+	}
+
 	/* Self MAC address filtering, to avoid frames traversing
 	 * the HSR ring more than once.
 	 */
@@ -1963,6 +1990,8 @@ static int ksz9477_hsr_join(struct dsa_switch *ds, int port,
 		data |= HSR_DUPLICATE_DISCARD;
 		data &= ~HSR_NODE_UNICAST;
 		ksz_write8(dev, REG_HSR_ALU_CTRL_0__1, data);
+
+		ksz9477_hsr_cpu_learning(ds, port, true);
 	}
 
 	/* Enable per port self-address filtering.
@@ -1998,8 +2027,10 @@ static int ksz9477_hsr_leave(struct dsa_switch *ds, int port,
 	ksz_port_cfg(dev, port, REG_PORT_LUE_CTRL, PORT_SRC_ADDR_FILTER, false);
 
 	dev->hsr_ports &= ~BIT(port);
-	if (!dev->hsr_ports)
+	if (!dev->hsr_ports) {
 		dev->hsr_dev = NULL;
+		ksz9477_hsr_cpu_learning(ds, port, false);
+	}
 
 	ksz_switch_macaddr_put(ds);
 
diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
index 78af51c182b91d4903c002b1b3f65be9599d19e2..86959d5ac16eb21fb7e1d984f6e65afc2a8593f6 100644
--- a/drivers/net/dsa/microchip/ksz_common.c
+++ b/drivers/net/dsa/microchip/ksz_common.c
@@ -2798,6 +2798,15 @@ int ksz_port_bridge_join(struct dsa_switch *ds, int port,
 			 bool *tx_fwd_offload,
 			 struct netlink_ext_ack *extack)
 {
+	struct ksz_device *dev = ds->priv;
+
+	/* See ksz9477_hsr_join() */
+	if (dev->hsr_ports) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Bridge offload not supported while HSR is offloaded");
+		return -EOPNOTSUPP;
+	}
+
 	/* port_stp_state_set() will be called after to put the port in
 	 * appropriate state so there is no need to do anything.
 	 */
diff --git a/drivers/net/dsa/microchip/lan937x_main.c b/drivers/net/dsa/microchip/lan937x_main.c
index f0fb9498026120b3069b31d01bd0252be6f15403..6e95630f99008ea2c02fc4998a004a34d732b2dd 100644
--- a/drivers/net/dsa/microchip/lan937x_main.c
+++ b/drivers/net/dsa/microchip/lan937x_main.c
@@ -770,7 +770,6 @@ static int lan937x_setup(struct dsa_switch *ds)
 	struct ksz_device *dev = ds->priv;
 	u16 storm_mask, storm_rate;
 	struct dsa_port *dp;
-	struct ksz_port *p;
 	const u16 *regs;
 	int ret;
 
@@ -843,13 +842,7 @@ static int lan937x_setup(struct dsa_switch *ds)
 	if (ret < 0)
 		return ret;
 
-	/* Start with learning disabled on standalone user ports, and enabled
-	 * on the CPU port. In lack of other finer mechanisms, learning on the
-	 * CPU port will avoid flooding bridge local addresses on the network
-	 * in some cases.
-	 */
-	p = &dev->ports[dev->cpu_port];
-	p->learning = true;
+	ds->assisted_learning_on_cpu_port = true;
 
 	if (dev->irq > 0) {
 		ret = ksz_girq_setup(dev);

-- 
2.47.3

