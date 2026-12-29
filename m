Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552875;
	b=CIS8dSo02r9f4YFx/GskP5QA0OuoJk90OMW3K7HqbUS6Xxprqc54Hxzo9s8D2d5DoLv9
	 Abzbih9WipwxNnXZAVK9xclU/Gvi/J6i6Vk5CwXYjPDRibJ9sYBQrJ1W0Y9JELC2SPYRg
	 Zx3FkjOazVPGRpa2GYjZckLvqIGEnPSNtdLxl2wtGiMLOoSkYVRFAx6VY8/l/JBRS/Nx3
	 dBCJwrdU174NAqrXzb/bpytCr2EM6z8oG9eTweWeJ3paNK65EG1PBCwft0wGw9XLLPOTV
	 Yi4gj6ON5hTn/rpsjol/innpVNQJVXTsj2bfYc+cjcmUIyFB+LKiDX8XeaWDbYjtnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
	b=XWWhWuN+gQTNA6o540BqXHl+HPMtneyhTO+LB/sEGsEK9slKD+Y7z0BTqcR0mERvU0cE
	 Yux8EKmJX65KSG1fTB/ymN8+XPd5zR9fMxyvWBXXtC/9J6RnAfER9m07gX8lJEtIXGinw
	 LwUUOhr7rblITmg7AyxXazLlF95ohi0IEd3yoOKLFdNrp8mjEZL+R22d264jcyHC73u0a
	 gB/JZukOcHD6sT/8F5kcLb8bXcxCDnLRql0eCxsgdMjjXetwSW9sGn2zNz9aZoEFIzzf8
	 36K+b05zO2cykLacpvLrBi/uffcZ1mB73OsYTnfTMHNNLUBSQ/njkLSPm89NiZDPgfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Scfgtpif;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D12606A684
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 14:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D12606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Scfgtpif
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2596105a12.1
        for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 06:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552874; x=1799157674; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
        b=ScfgtpifDKBdbrXqj94sfGN2bRvMdmb+y0HB15VhHt5AGtKus8WHE/+L6/ye+eSj0C
         Dl5/g1JUfaLBG40emuVQwJ2F+5Y+Lv5wUjXKdEWGAwJJn6AcnXcHoiDHdIidSBeirQA2
         r/JUu0c6VQZJT9fOUBgbzgiQaLNooC9jYYuDrOQHqasXkg2poeiiOdbg0iZ09tb/SR+3
         UlXhA8Xjk4RFrflyjqeuQVRxtK8ivNciskHFLexKIq9qHDtzRYMaPvd+TTm8zofgTfy0
         w42zi+qfoeyR0loZtAdPOtoBbm4h1x6GNlpR7cumCK88LTa3TV38L0PEIaF79IvqxCBD
         dDWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552874; x=1799157674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
        b=vJQ6S3zqlzJ6nPb+lUKkHjX8ZcRKlCkuBxhRe842l9wrrgPArMTk+vVKZTFORi24St
         ULRCdy1AWgTISstQHSH/oM+OiKKGgs8rdEZxSqhvKao0QRaUBPo3h5Rw962lbwyFNtE9
         cqvWTcLiVgy5hF6JMKL2bDDYnehd4flz8+b/KjA7yyNJLhsUwM/GJqeHRHTDawwGxj6g
         DxP7QeRo4anrmS9yvNYyaPvFeTfIIWKCpJoB2vMMXHZ47PgapmVX9RMhazbkVgMQssku
         sH37CMIsmG1O6oZXGFFzq+zZhV3tDlG5h7vonv/1DJ0tYFiBGWV5i0mW19olVJHkLITv
         W2gQ==
X-Forwarded-Encrypted: i=1; AL+hErE57JaYzy1JSz5ig6OgYqtOCsT8oBzroPv5b8jRGH4LmCGe/N5qKfKFcasOJ3zuChcpqY36Ahc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHI/+VBzND0Tc8TlHh+s2tmzg8pCT/HbpgbsHLuGNtdafsvVHL
	ibBWdNqyJHrrZqgWDSzGpMK1+2F+yuLNPpSUJdoKXckhZI1pq7PejgJG
X-Gm-Gg: AZFdTZcZnvyR7YMLALhhg16qBWkcENtABNYvJvUDYchxWKUi90ol1QbmyNF2knbxqYY
	vvGpCLUdJ4kecFPsZOPU50tJqTwCEZ8Ezt3YmIUfFcx2n3FvZbzfHDVSCJ82b+ru+T4KbYjnIBN
	uybgHUPbWATi6Liscl8vZKuGnPxPXAbZzXlxwDusYZfTEOt4DujOnJzuSP4fcicmciOVA9JzLxe
	+FUO3a8Z5Ti/tfAJhjHpdzMOQ+3wOtfxf43uxwjvQYtz+95WpoGGYjp2b5HajtvQbBKD2QDoL+C
	Pr8Bm5bUx8DB3LO16wObfXr0qBLCnA6wLRRuc/laT6MLLKZtD0VcJk2tGSxbFXB+7LidR9VCyjl
	Qq0CWodtFOOieoy+APYTgTvXVqr6COm9DLH6O7LF+zYQ8aj4ACYeylwQHiK2hGXS3r1F0m5Yq79
	MtQ35OB0nF8ICiffIsgZvfcO0WhP14A6uHw+gW9lIOun9ISjytz6GyT3VCWUZl73tDUE2GyrSqw
	NM1yrpnC5nMMngv+SaLyYjbvHefTnEyJ76XbwYuGKgxt8tj+i0G9Mx+FecdY8yw/zbJWfCRqyGw
	6pFlP0wiBUlTm96U4JvD14FUEPNubkLbzKIP+cjFSzZFzqdrHKlBKC9cxBk4Op6s
X-Received: by 2002:a05:6a21:918f:b0:430:f67:f72b with SMTP id adf61e73a8af0-430dca37bd0mr21321942637.21.1798552874176;
        Tue, 29 Dec 2026 06:01:14 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm5583962a12.28.2026.12.29.06.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:13 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Tue, 29 Dec 2026 23:01:06 +0900
Message-ID: <20261229140106.657-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to the ingress of an Ethernet device. The
MAC header offset is then the start of the payload. The receive handlers
of the Ethernet device take the payload for the Ethernet header, and don't
check that it is long enough. Two of them write to it:

 - The ebtables targets snat, dnat and redirect, if the device is a bridge
   port.
 - bond_handle_frame(), if the device belongs to a balance-alb bond that is
   a bridge port.

With a payload of a few bytes that ends at skb->end, a part of the MAC
address is written to struct skb_shared_info. It can overwrite nr_frags,
and skb_release_data() then releases whatever is in frags[], which is not
initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   br_dev_queue_push_xmit
   br_forward_finish
   __br_forward
   br_flood
   br_handle_frame_finish
   br_handle_frame
   __netif_receive_skb_core
   netif_receive_skb
   tcf_mirred_to_dev
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace.

Add an Ethernet header with zero addresses and the protocol of the packet
in this case. The bridge then drops the packet, because zero is not a valid
source address.

Dropping these packets in act_mirred would break setups that work today:
if an L3 tunnel is redirected to the ingress of a dummy device, the packets
reach the IP stack.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
crash the kernel anymore. Ping still works between bridge ports with a
redirect to one of them, and from an L3 tunnel that is redirected to a
dummy device, with and without a macvlan on it.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Fix this in act_mirred instead of the bridge, so that all receive handlers
   are covered (Nikolay Aleksandrov)
v1: https://lore.kernel.org/netdev/20261228115219.875-1-sbfmt06@gmail.com/
    "net: bridge: drop packets without an Ethernet header"

Dropping these packets in the bridge or in bonding is not needed with this
patch. The transmit side of bonding has the same problem without act_mirred,
and gets its own patch: "bonding: don't write to a missing Ethernet header"

The reproducers are not posted here. The maintainers of the bridge and of
bonding have them, and I can send them on request.

 net/sched/act_mirred.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 657dbc86c..01b8f0872 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -17,6 +17,7 @@
 #include <linux/init.h>
 #include <linux/gfp.h>
 #include <linux/if_arp.h>
+#include <linux/etherdevice.h>
 #include <net/net_namespace.h>
 #include <net/netlink.h>
 #include <net/dst.h>
@@ -251,6 +252,25 @@ tcf_mirred_forward(bool at_ingress, bool want_ingress, struct sk_buff *skb)
 	return err;
 }
 
+/* Give a packet from a device without link layer header an empty one */
+static int tcf_mirred_add_eth_header(struct sk_buff *skb)
+{
+	struct ethhdr *eth;
+	int err;
+
+	err = skb_cow_head(skb, ETH_HLEN);
+	if (err)
+		return err;
+
+	eth = __skb_push(skb, ETH_HLEN);
+	eth_zero_addr(eth->h_dest);
+	eth_zero_addr(eth->h_source);
+	eth->h_proto = skb->protocol;
+	skb_reset_mac_header(skb);
+	__skb_pull(skb, ETH_HLEN);
+	return 0;
+}
+
 static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 			     struct net_device *dev,
 			     const bool m_mac_header_xmit, int m_eaction,
@@ -316,6 +336,15 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 		}
 	}
 
+	/* Receive handlers of Ethernet devices rely on the Ethernet header */
+	if (want_ingress && dev->type == ARPHRD_ETHER &&
+	    skb_to_send->data - skb_mac_header(skb_to_send) < ETH_HLEN &&
+	    tcf_mirred_add_eth_header(skb_to_send)) {
+		if (skb_to_send != skb)
+			kfree_skb(skb_to_send);
+		goto err_cant_do;
+	}
+
 	skb_to_send->skb_iif = skb->dev->ifindex;
 	skb_to_send->dev = dev;
 
-- 
2.43.0

