Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037312;
	b=VnD0pmwrs/9sS+XANj0wJ3WSes92doglfbaGFtDcAbdP3PYUGWGywl5QWMYWM63mE00l
	 WlPynTaJWgHbJFWSz6Z7nE/y1e5+DNY0KRepWAqEJqg5XYVK1jOudWCy796M2ynq6BkX4
	 Fql1RDEeS8n12vz147Ao8D57rE5jjePMoyfUya7LC24uuODLd0Kc4fx57aJiw1Z6/SWFE
	 LXr2NjBoyDgxwt5fohBoNiBteo3y2VGPxE7uAQ+I2YTIz/y8Q/0kZLSvQnQQx5OWFuoyl
	 RdEoWIJ/ncRazKBx8P/A2t96MkI91TfkpurFyYWjlFNSPvEqd4nMvfyJUFUi6hVhYAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lOa8mEHVn1DhQK42hq1y58dgWMuLCiLt6Dxf1k1vl6A=;
	b=gR+CFmkCc1H3U2SRJvk1XC+7jUGA298skxH7nR5uSBeAfIM8KgbOh+6dldgzb/90qNlp
	 furIEaqdNjYWMzzmJGNWNJtt21+ggR7vOb8REdXiX9jQdWroJDSVSJN7LGilQRiPe5326
	 +z013Njl2T3hZqOWOw0GWBQWLsQW/UK0GjJcxsLynaAv/VYAx5CGInDH7RNY2zMdGDa84
	 FaYnhQnoJyZxK7oaL3YEJ6lmg5xSkpjNml1lULFAjiG3q1sX2mhdw+Q3Ws582+VJaQCrH
	 qHP6L3R3rGNytvJQqp5VSYHeYA2ImUrALTQ4r4nDh5HIOAkp2Ip+PHF52yOYvVJG/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhtG8cT6;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367A8606A31D
	for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 01:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhtG8cT6
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso2099969eec.1
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 17:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037311; x=1797642111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOa8mEHVn1DhQK42hq1y58dgWMuLCiLt6Dxf1k1vl6A=;
        b=WhtG8cT6YtDtK0oB+YK7SvzK9lYc0dLffptpeOjWUiIGdASyQ1UebrXnOdnENhwZbs
         NFBWl5FB5S7glmPNlPAqfFbJyJsQ3k1oEkWZuGHWG3XI2h6u2W3eMeeI7vkFHrqsGs4g
         v95jx5X93XV9Thxq8FN0VlT62GvQT2G4pCyuWCNfQ/CUdjq4Ns58L4iUIFHbyqH+gJTC
         CxL/eTKNwwVAuXsqlExpB1YEiVWdYfOdhntPVl3r9yCym3Wh3jq/Ym6SHutOQKtYv7JJ
         yOE78twgHtfoOvo4+MEfFlv+CLiSjIo9kdv7BR35cUcLLRRmWK7EJyjLFrEwIlKOX8RJ
         uG1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037311; x=1797642111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lOa8mEHVn1DhQK42hq1y58dgWMuLCiLt6Dxf1k1vl6A=;
        b=h6a368XTvBwMRxAcUW7FlfuLBVk2d35bhDJgsj/A2O0EtvHzpOK6cuq0I2GG4+phwe
         MqFGEf8iZtjs5idJ4RweEBI+xg3hYH5DXIM0HPMckQKy3mBQ5y8PDdM0SQEUJU4o1eVq
         JRt8x2rp3EEjePAGs9djLjcwErrtsx0HI+UBHFePR/ZXEBoye8RX6wyVtcymMLC3dULr
         dWi39D4cgrAQYiWYJEQHVsbeyULbe5WQCiOWTez2IBp51wUp9xogOaoBamJV3fMF4H1d
         M09j3qHJiRnkdIIFCsVmAqqWUfDsvKkZ6Rnvu9CcdiMdw+7baTq6JGFEl6yYauwG2LAW
         SM+w==
X-Forwarded-Encrypted: i=1; AL+hErHRTwWMIrZFMcQ0mpy8Adtr2TRbFnPV2ks6axI+XQNCTUrIH3srpYIQ2IDyDiCYng3Sl6Towpo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFlRxShkMoRPePdS0IIZgVqw0X5NVzOOq5H+O+TrjMWieTo0kOB
	GjlOhV54kRUXZsBTlrcRZhHLNBPpol+L34jyJYD7Cmrrr44YJc+9P31Z
X-Gm-Gg: AZFdTZdieaphfs0YW9q3/oC8HqyaG0tG0Wl37zxfFBfPe+s/7ewD2SRSp2BXnv6cvsm
	zxk1WqDrCTQafiCn7p/Iyxe5Dyo31/JEpVihbScpv03dUdbSVCDn35OEdB+Mn3xDhHzpNlY7eYg
	qu3iKODI23iG1pvvs0O23/wJCwtBicQwTOI9oRDCGg/JOr6a2uxELLZcG7QHmWlnsDEoMvpgdo4
	iUh9hAws6vHmInL51rEWvVovm6lBsWTdSsqy3f+DNuFgnUGW4UoFGDVhdeLd7jM2YSutdWsmC4j
	8zi/9waUJInPRPonfA8Tu7hUl9fVVdjMGt8zAf2WwS0PNcgz0AN2y5jH79rlFygNTU40INtqDyN
	aZCMHDUTfri/blCLlPQRrqZsdHbwYXUBrOAfksNdHK84kLW1vS40czBGXTcu3uIrjcza4yGwXDn
	w/+3jgbK/zuSnXRruCKSe0FBxsl62muy3gQSeFkH29yOLw86bfwRbCVb5KYXhy+IDwel86AYSGc
	pipfhP9dVUZi3hDMag5TMeYJJjrZ0isHQtfdpOhclHAFx2x5K1JanGZufS77GlUM00HZDdv2iE4
	/SlmWQs+zsH/XJAfgfK/aMw1+IhLPUv65T6qgYEWBvgqI+1IgcEenq25xt84kTb758IZl1QRmT+
	DB6GTzVbTbVAUIBhE+C9MTsY=
X-Received: by 2002:a05:7301:3c0b:b0:386:bc40:1508 with SMTP id 5a478bee46e88-389e36212a7mr3934340eec.14.1797037310945;
        Fri, 11 Dec 2026 17:01:50 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:50 -0800 (PST)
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
Subject: [PATCH net v5 1/4] rocker: fail the bridge join when the offload fails
Date: Fri, 11 Dec 2026 17:01:39 -0800
Message-ID: <20261212010142.3570196-2-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212010142.3570196-1-koralilgun@gmail.com>
References: <20261212010142.3570196-1-koralilgun@gmail.com>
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
offload fails: give the port an internal VLAN of its own and the
untagged VLAN again, and clear bridge_dev. Return the error of a bridge
join from rocker_netdevice_event() with notifier_from_errno(), so that
__netdev_upper_dev_link() rolls back the link and br_add_if() fails.
That rollback sends no event for the unlink, so rocker must undo its own
state before it returns the error. A failure of the first
ofdpa_port_vlan_del() in ofdpa_port_bridge_join() now also fails the
join; that path has no undo, as before. The undo does not check the
errors of its own calls, because it already returns the error of the
join. The undo gets the internal VLAN ID of the port in the same way as
ofdpa_port_bridge_leave(). So, as after each leave, the port can get
another ID than before the join, and it gets ID 0 when the allocation of
the table entry fails.

The undo alone does not leave a working port. br_add_if() calls
new_nbp() before it links the port, and new_nbp() sets the port state to
BLOCKING and then DISABLED with SWITCHDEV_F_DEFER. del_nbp() runs
switchdev_deferred_process() before the unlink, but the error path of
br_add_if() does not, so both states reach rocker after the undo.
ofdpa_port_attr_stp_state_set() applies them to the port that is no
longer bridged, and the standalone port loses the ACL flows that pass
ARP and link-local frames to the CPU. The deferred ageing time from
br_init_port() reaches rocker too.
ofdpa_port_attr_bridge_ageing_time_set() sets the ageing time of the
port, lowers the ageing time of the switch to that value when it is
smaller, and runs the FDB cleanup at once. A join and a leave that
succeed leave the same values, because the leave restores neither ageing
time, so this patch does not change that handler. Make
ofdpa_port_attr_stp_state_set() ignore an STP state for a port that is
not bridged. DSA has the same check: dsa_user_port_attr_set() returns
-EOPNOTSUPP when dsa_port_offloads_bridge_port() is false. rocker
returns 0, and in both cases the change is skipped without a message.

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

