Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864905;
	b=SWOc4a7ZfYcq/cAjipmkHJr2TuhxKkll2w8VKCwTzDas3IXPz+Vs4fBf55U4cDC9Uwx/
	 IhECRbgsOetBe8aD95v5Iqz2pdm8sye6zX9m60rV7K/nNnkiqGdjzeagwNqj5CdLC66vC
	 KyBpE4qgqk9M1QF2hNgQPIpYJwueeXep5h0UBLtnqbYEG78Xq9owmz/zyVNROCeCLqHZ8
	 zHot28UrhxhD+4vozIU8i7lrvusu2A2S+3z+cPDkrjNqDXvy5ovgFBFnM4qunHfg7K+qY
	 Tk2B4wgGJEJu7GLQUKSjZzW5cZUs+DDhxiXXJhRRwkQbB1u3ibZQZ2eHWGI6NFVWDrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ugtTLmCalwHHBTBBeoK1eXL1q1HddA9cQrZElNamdvM=;
	b=xQpPwRCHJAhqJWofz2McPK+YSO6IVkRS2qVc3svc05DNmLKsYk1OqDzUbxi59PTAxJKP
	 Th8JJaQtpKgdsPJ4cK1gq12kXFiUMKXqg5E135s0Fd7DlM30DM2MbyYtnDEzikk5Kq5s6
	 0jSMfiZlyJKvA0ERT/lU3hoUCL1NRgVHmyKY/tcNgUpXx2AH/BhFaQRO0isnqs7afJHLb
	 RugUfnrITy/jZFFHpD1KBjsPo/xrRR41KkxH5faEf1mAUmS5Gkkyu/JA3FY2aggrGmo1n
	 qO36nbFRkEVQF5fcxS7LL9UWGAzMfMsYHL9TaFEtkBddlIgMkd3EQlYOeA2p9/vCXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZK89PDmD;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E6B606A31D
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 01:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZK89PDmD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso517237eec.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 17:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864904; x=1797469704; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugtTLmCalwHHBTBBeoK1eXL1q1HddA9cQrZElNamdvM=;
        b=ZK89PDmDn2M4p1qwhd+OMBMso4XyLHNT2BY8ypJdlfqL6bN4N6e/8zmSRM0BB0QTaB
         X7jzmImg1rWcroXXcMA/A40pTy4Q3XzZpxjnOsA/EBAq+Gvnc4KSeFSUmForBqAKWFQl
         oK9VizrOdwmrZndu8OhDr56p9iYhg53j+kC3nTIy/0x80gm1ixk5EoXc+mcx1jrouZGe
         Zvg4AQaZZKD84p/u4TjjqGAIh0gHbkOJBh5QoxfVfg95VAU7AIKQQpduWrKCsICoJSDP
         X87Rpnyre5Gbjxt7DzE0RlsSAMsaKmcEUWMy5wzZV2Jw7Mfy3S6WXleDsbEno/DiGa/K
         ahwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864904; x=1797469704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ugtTLmCalwHHBTBBeoK1eXL1q1HddA9cQrZElNamdvM=;
        b=hk+Y7xTF+BPDocu/L3wNWA1tl0jdfKhmTa+Dis/pf9Pmn60HZEcI0L3LJF7ed4aIAm
         5ZpVvG/jzRn0GGRcVY/QM2ba3U6Obei8JY7reiJeNyEmug/h5yi4CiSE+3RCI84kq3y9
         CePaWvluSh0NtG2TYRbDnDW74DtlDuPig1wOHtZZekL/JSNzPtpWzCbEBRyweY5Q3zlh
         TgaUoeLWk70Cfhh+kqC1VN7pgRWRBgx3YOwiNqbqEmOdlEOIRB8gVj5pFOzM6EB0uv9u
         nVT04WkzNR3zkb/TPgzekZLXzz2jfLzMkoDjgkq1ijcneABuDFHEEbnLUYv4oCkCASjf
         tzAQ==
X-Forwarded-Encrypted: i=1; AL+hErFUlQ4+FTThc2kgeBqYVZfrsp5w/SJaxVupQnH+itxEuEYpnvOVC7DGORXOAwKCjuo+yUoKSO0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHNbMhry0yuYJwG+RpSMk0NoeSVCxfrd4+xVZ1Gp3gv/LzyWPRk
	EwYiFL01SISxNFXA60wzgkS7WlEP3bKv59AkeXsmt3asA5FqmEmkdFT8
X-Gm-Gg: AZFdTZcFB7AnVbZnBmpXrizAE8fRn2FQItDdjEbEUoE2SKPKLAuufaAO0nyubIqrzhY
	v6sX1vHEp7V8TBVYPWXr4kupnXilkxSPX/u4/cjjCCJQa6C1eBciiWg6CsSiNu2FcTzNJOlEMl9
	q7/UA8+IYkevr7E3LfAKOv4Lm1soed7auA7b1iE1g4NiX3DZQO3C6y8MQhPtRXThwshPmc/hh8k
	EDvidUfwQ3KbB/gKTiVxuQkgfaKUDS/tVWkYyYGgSf3pY1jF6g/62G85aRguEywcfpYZuLALCH0
	Jez2zYDBJnDvDoI+wTkGctsindwn0RvX6khwAj85oivpuhS9bOt/UdUdo0P8R+j1cMVIIG2clEX
	5Cct7a9lX9tseK+0Yzae00i/egkzaoN0n/MeKJqGJvdlRjYXkyBaZCD5SZFYt+9yKS9CaqsAGch
	erJBmmCvQjRQ0fpjN2jAdq+vxCt5ILI6tgVIDOUCQC97PFZaqvjqzX0bgyuaLActzF5oZvgDTiT
	o7gtaQikshCvaofYo/Jj07JphHMKTauqFpYDZTHZd0ApsVGV3+hRR3vg8Wd1MVaiXCpBw9A6RtW
	+XOc0d4RsRrvikYxCfzJuggV5SoHL8yg7B9TB0h8RemkHlx4a+PjxemRshFrHNjpvV1d+WL4O2+
	NvA5pLZsdkgyeT9Si1NeTXfI=
X-Received: by 2002:a05:7301:3d0d:b0:383:9f52:e54d with SMTP id 5a478bee46e88-389ccaf5fd7mr1679182eec.8.1796864903912;
        Wed, 09 Dec 2026 17:08:23 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm13693822eec.7.2026.12.09.17.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:08:23 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v4 1/4] rocker: fail the bridge join when the offload fails
Date: Wed,  9 Dec 2026 17:08:12 -0800
Message-ID: <20261210010815.1596371-2-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210010815.1596371-1-koralilgun@gmail.com>
References: <20261210010815.1596371-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ofdpa_port_bridge_join() sets bridge_dev, moves the port to the internal
VLAN of the bridge, adds the untagged VLAN again and then calls
switchdev_bridge_port_offload(). When ofdpa_port_vlan_add() or the
offload fails, it returns the error and undoes nothing.
rocker_netdevice_event() only logs the error and returns NOTIFY_DONE,
so br_add_if() keeps the port in the bridge.

At the leave, ofdpa_port_bridge_leave() calls
switchdev_bridge_port_unoffload() for an offload that did not happen.
When ofdpa_port_vlan_add() failed, the bridge never counted an offload
of the port, and nbp_switchdev_del() hits WARN_ON(!p->offload_count).
When the offload failed with -EBUSY because all hwdoms are busy,
nbp_switchdev_add() keeps offload_count 1 today, so the leave is
balanced. A later patch of this series, which counts an offload only
after its hwdom is set, fixes that count, and the leave then hits the
same WARN_ON().

Undo the join in ofdpa_port_bridge_join() when the VLAN add or the
offload fails: give the port its own internal VLAN and untagged VLAN
again, and clear bridge_dev. Return the error of a bridge join from
rocker_netdevice_event() with notifier_from_errno(), so that
__netdev_upper_dev_link() rolls back the link and br_add_if() fails.
That rollback sends no event for the unlink, so rocker must undo its own
state before it returns the error. A failure of the first
ofdpa_port_vlan_del() in ofdpa_port_bridge_join() now also fails the
join; that path has no undo, as before. The undo does not check the
errors of its own calls, because it already returns the error of the
join.

The undo alone does not leave a working port. br_add_if() calls
new_nbp() before it links the port, and new_nbp() sets the port state to
BLOCKING and then DISABLED with SWITCHDEV_F_DEFER. del_nbp() runs
switchdev_deferred_process() before the unlink, but the error path of
br_add_if() does not, so both states reach rocker after the undo.
ofdpa_port_attr_stp_state_set() applies them to the port that is no
longer bridged, and the standalone port loses the ACL flows that pass
ARP and link-local frames to the CPU. The deferred ageing time from
br_init_port() reaches rocker too, and it sets the ageing time of the
port, as each join does. Make ofdpa_port_attr_stp_state_set() ignore an
STP state for a port that is not bridged. DSA has the same check:
dsa_user_port_attr_set() returns -EOPNOTSUPP when
dsa_port_offloads_bridge_port() is false. rocker returns 0, and in both
cases the change is skipped without a message.

Keep the OVS case as it is. ofdpa_port_ovs_changed() sets bridge_dev
before the calls that can fail and does not undo it, so a returned
error would leave bridge_dev at a master that the port did not join.

rocker logged and dropped a join error already before the commit in
the Fixes tag. That commit put in the offload and unoffload calls, and
with them the WARN_ON() at the leave.

Tested in QEMU (TCG) with a rocker device of one port, sw1p1, cabled
through a QEMU hub to a virtio NIC in another network namespace. A
local knob made nbp_switchdev_hwdom_set() return -EBUSY as if all
hwdoms were busy:

  ip link add br1 type bridge
  ip link set sw1p1 master br1    # knob on
  ip link set sw1p1 nomaster

With the count patch but without this one, the join succeeds, rocker
logs "failed to reflect master linked (err -16)", and the leave hits the
WARN_ON() in nbp_switchdev_del(). With this patch, the join fails with
EBUSY, sw1p1 is not a port of br1, and the leave gives no WARN. Then a
ping from sw1p1 as a standalone port to the virtio NIC passes 5 of 5,
and sw1p1 joins br1 with the knob off, passes a ping through br1 and
leaves without a WARN. Each kernel ran the test in three boots. Without
the change to ofdpa_port_attr_stp_state_set(), the standalone ping lost
5 of 5 in each boot, and a dump of the QEMU rocker tables showed that
the ARP and link-local ACL flows were gone.

The failures of the first ofdpa_port_vlan_del() and of
ofdpa_port_vlan_add(), and the OVS case, come from a read of the
source. No kernel selftest ran.

The Sashiko AI review of v2 of this series pointed out that the count
patch makes the WARN_ON() reachable on rocker and that no patch of the
series fixed it. Claude Code found the WARN_ON() after a failed
ofdpa_port_vlan_add() in a read of the source.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change, this changelog and the reproducer, and ran the tests in
the VM, under my direction; a separate model instance reviewed the
patch. I reviewed the result and checked the test output.

Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/rocker/rocker_main.c  |  8 +++++++-
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 24 +++++++++++++++++++---
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/rocker/rocker_main.c b/drivers/net/ethernet/rocker/rocker_main.c
index 0fcd65fc0af7..e721b68625c6 100644
--- a/drivers/net/ethernet/rocker/rocker_main.c
+++ b/drivers/net/ethernet/rocker/rocker_main.c
@@ -3101,9 +3101,15 @@ static int rocker_netdevice_event(struct notifier_block *unused,
 			err = rocker_world_port_master_linked(rocker_port,
 							      info->upper_dev,
 							      extack);
-			if (err)
+			if (err) {
 				netdev_warn(dev, "failed to reflect master linked (err %d)\n",
 					    err);
+				/* Only the bridge join undoes its own state
+				 * on an error.
+				 */
+				if (netif_is_bridge_master(info->upper_dev))
+					return notifier_from_errno(err);
+			}
 		} else {
 			err = rocker_world_port_master_unlinked(rocker_port,
 								info->upper_dev);
diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
index 1e0558bd78c3..4d59ad76dd17 100644
--- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
+++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
@@ -2471,6 +2471,9 @@ static int ofdpa_port_attr_stp_state_set(struct rocker_port *rocker_port,
 {
 	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
 
+	if (!ofdpa_port_is_bridged(ofdpa_port))
+		return 0;
+
 	return ofdpa_port_stp_update(ofdpa_port, 0, state);
 }
 
@@ -2583,10 +2586,25 @@ static int ofdpa_port_bridge_join(struct ofdpa_port *ofdpa_port,
 
 	err = ofdpa_port_vlan_add(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
 	if (err)
-		return err;
+		goto err_vlan_add;
+
+	err = switchdev_bridge_port_offload(dev, dev, NULL, NULL, NULL,
+					    false, extack);
+	if (err)
+		goto err_bridge_port_offload;
+
+	return 0;
 
-	return switchdev_bridge_port_offload(dev, dev, NULL, NULL, NULL,
-					     false, extack);
+err_bridge_port_offload:
+	ofdpa_port_vlan_del(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
+err_vlan_add:
+	ofdpa_port_internal_vlan_id_put(ofdpa_port, bridge->ifindex);
+	ofdpa_port->internal_vlan_id =
+		ofdpa_port_internal_vlan_id_get(ofdpa_port,
+						ofdpa_port->dev->ifindex);
+	ofdpa_port->bridge_dev = NULL;
+	ofdpa_port_vlan_add(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
+	return err;
 }
 
 static int ofdpa_port_bridge_leave(struct ofdpa_port *ofdpa_port)
-- 
2.43.0

