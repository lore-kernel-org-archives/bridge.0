Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438993;
	b=v66eUiJw5lc5BFPr8wbwPLpl3iePtGFJqtiZtBk86i2yeaebRvwKMvyfjVsnGPHWlCia
	 lxQmtT/TbpX0Q11Rx3dgvcSSBK1+ppOWulyogPxFLsmgBjQ2t9AqusIs155Vd4kWBpDnQ
	 Yj3Nihqs86OC0BJUjVwB5Lf+aoJtgRUKtVGY9fupogjphPlcwVg5WQBgzPHS3dWlEbKN5
	 mrNG7AQD9yvMMxx+E2TvQTb/7/EvRRhCQAe9gEwmz0mIVm3Rk76paQewAT/ysZjkZCzvZ
	 j418Da4JvEMNWfz8SO5G8iebk9t8gRZJSdWOouuHm8TS3wPnnAo3GCQpuyl2Zsnuz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TUAuO5yOdwGkmEzBd+hW2eRsuSeUnsMuawy2lCtGWHg=;
	b=XjY8jLTuEVjbeQeZwovJ2UJ1zDtQKVZ5/O9wbcAnJeGEcQlA3C9V4OASIVy1y5nTFfMu
	 9aBwsILuLj+kbizk+ZPSzffN/FEG2HLcy1iD+0ETfdVuQhcEVG6tKhzF13vQEcMrm3mVu
	 D4NiJjFvidH3KcZi1/ZZXmuiD3Bo2dMVQhVJbU0DGxd1sbuIitvmK65jYdvAF7N1rMi7U
	 CGVfeN4OcABP7hpUewN//zto2rXSmyKMfZCTbFkBCvB9KIJwK753Gwj0HBtz6cyYCr6nu
	 3I20GeDiJsioGoW9rgKj02sQXY2e/7Pd/AflFE8m07GibhifqS2qajVT/KtIAdoIjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vB3qUT3H;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB46606A33C
	for <bridge@lists.linux.dev>; Sat,  5 Dec 2026 02:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB46606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vB3qUT3H
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so3619689c88.0
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 18:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438992; x=1797043792; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUAuO5yOdwGkmEzBd+hW2eRsuSeUnsMuawy2lCtGWHg=;
        b=vB3qUT3HuD0vY4KePDaVNFGUjtQHGfXQvEN0V7MsZIQvoVJ1/p7leNFOZVYH2c058N
         wIiYCf3mVE2/nRq8LFIwSuW8BwWVXbk3t+CtZvFQ3X4dN3fQV42H6yfwavqXQ9Tlkfgv
         7c6PfygVg0K6JF8mTApwCwMycsKFbsxAMRWbHe2GQleUZqKMTT2HACKsPMY+zVbnD7jR
         RfH38ScnC7v3EspFQixO7cU+AY4JibT0h/21M+MONBofWj5bundTnEMm3BrMiA+laqih
         YxTT2KI7X2ZgByCe0kqoWH8MyxJGdWBEcUznSj5BPqF8zHARDIJ1uD/Kt6OnttpxUMCn
         37AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438992; x=1797043792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUAuO5yOdwGkmEzBd+hW2eRsuSeUnsMuawy2lCtGWHg=;
        b=KHPdkwa/tFg+EYSTzrzoOEFDwoAu/VrGt+/O09F4D1q7Tj/BQ3qK0Fn4RSHOKyq0VS
         uCaSM09iZcAHc5chiYkvc8yt7/dZMUvNigIZ68XmgzDMJQkktw6zTr/PsXoJ/m4IO0be
         mbGIug8gM1o25HSWriGnqDcnCAO9IBG+tcoU7y4OlTbETbGaiGGKLZIgYymjWRnQ4WWP
         IgDwMQfVXWWccKF6Lc6P6VJRfran5pTPbQ4PT36zi+EWHObps3yZUPuFfkILpisry0HM
         DdqB+S+ra8wH9M1ARwJXCzAtv0nByjaKoRtLYNuNeGmzuDEbJqCLng/i90w6hf0kabpn
         MEoQ==
X-Forwarded-Encrypted: i=1; AL+hErFnGjrCZseVVq6UDs5mnjcMzaoNKhYehVnM3iDF1yXbnY3LpDB/f2P1m0qNSnobsSmDNCNFFs8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGVSsQPAM68Tu7VyOhxb/nBOU++SP9f+43wBoMU2jlJei3hBZDf
	CeTQv0K065F6L1RJgtzB+rYya65+lis0BuZnybGwuPjdFdC1FZBmlIK9
X-Gm-Gg: AZFdTZcxwVnt6yq888afeO7OY4JzIefIoF+tN3AT8NB49lOI7MbE151nMzlnYHs+WnC
	Hqt2soSrl+XNFLYEyB6wxjr5zl3c27hEu93hr7AfQvyn4OD2V2EzzzMU211vfYuj8YPG4aTYmKe
	ly6yPkRk6wRNcjKLNnXZcMpm0/UWfg2Qx17wtDvRFU/YaYsxaO+2UDnrCPHbhZ0/X3dX6TeT21A
	Sbmjwk31ICpcY4eacBi/XVkByZJmUg4XFRXmvK0YsboELezufywDfTeBXwaTJXBOMWofATVfIlK
	vQS5SGZfxgwEEvcWvFzr5xXQ3M7wCqXez515T++vGFjvyFcaLNGyUHJhKZOg+7xBmCgjJgD65Sz
	GPOz3fdLi04FXPBD6yF005ZnUBmPSf6zpBCHxUyg7XggKVuawZcfwAirWqsjyX3DV6BWs8px5KN
	HRoyzWLi8AwTmASF4m81UpAHVy3ZfWHGMnhGx7J1ovZna3W8vNLO9Zq84JqJzLYcNOEVpfCopLj
	k3dPIlOVtqBXwgREyKakgk9qtVyyx4X9m+W8bx+3FaKEClAfXEk8GrE0nV1IWrHDntlwJdd2nJy
	UbCo9jXV7TQu9sVJVeSfwqjAg+mri9m87kN2vKgHtS64GPjNWiwyghQa4DRw4GtDiL2fPtRWBws
	U8/9i4y0S6yUO80S4IJoC2Fk=
X-Received: by 2002:a05:7301:d811:b0:387:44b1:fdc2 with SMTP id 5a478bee46e88-387521ace8emr3814092eec.42.1796438992107;
        Fri, 04 Dec 2026 18:49:52 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm17797155eec.10.2026.12.04.18.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:49:51 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v3 1/3] rocker: fail the bridge join when the offload fails
Date: Fri,  4 Dec 2026 18:49:40 -0800
Message-ID: <20261205024943.3657727-2-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205024943.3657727-1-koralilgun@gmail.com>
References: <20261205024943.3657727-1-koralilgun@gmail.com>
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
balanced. The next patch fixes that count, and the leave then hits the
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

With the next patch but without this one, the join succeeds, rocker
logs "failed to reflect master linked (err -16)", and the leave hits
the WARN_ON() in nbp_switchdev_del(). With this patch, the join fails
with EBUSY, sw1p1 is not a port of br1, and the leave gives no WARN.
Then a ping from sw1p1 as a standalone port to the virtio NIC passes 5
of 5, and sw1p1 joins br1 with the knob off, passes a ping through br1
and leaves without a WARN. Each kernel ran the test in three boots.
Without the change to ofdpa_port_attr_stp_state_set(), the standalone
ping lost 5 of 5 in each boot, and a dump of the QEMU rocker tables
showed that the ARP and link-local ACL flows were gone.

The failures of the first ofdpa_port_vlan_del() and of
ofdpa_port_vlan_add(), and the OVS case, come from a read of the
source. No kernel selftest ran.

The Sashiko AI review of v2 of this series pointed out that the next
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

