Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257496;
	b=XYqmKQaGjE6NnUPIJ8bRKRdT1loINbgtoCmWcLsRb7FID8/eOC0T6hu5XWQhD4OE8Hsy
	 WVywFs53EGXou5i0E+hy9veWpPiGB0ElgYSBb55Jld5/pYWjtgQuBWMA9p2jracT3aX3a
	 lNT/yw/uGr/sjaiHW7Lu0oMOp8dfPUr6K3vHbpiBkvD85rO4s5ZEQxIPqZoDHmmfBCeqx
	 beIheKux/lK66SyPZxxLf3+eiTE8DsLovyU5nqbxX1cW2HrlNP+pP7qoNWIWOgNAsXEml
	 UcmQ4mQuROIKznIf9tXsEoaBxlsYE+Ah91vYoBEawX66o5bf3rdzDgbJfaahuiLJBxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUJE+zIwo1aVwM4gGxZ7uEY+qw3Q6gQolqTqi4blyp4=;
	b=Yu5PF9LlFPZHhBY/T04tZbCxwhM4V9K79Wopoh51NocTARFjlBPlbyqTgZ9aQ+BYbg4y
	 ih0wmEUwV3g4HxWH2WCFyEV7uDcPxUMnv3cZSRB4K6KfUSfWzqDHAJbUcCNhURPr3X3c+
	 ZzOJeuHI9whCod5UdkzggKZUjzVkr8lPg31CIdE4d1dN39vXSC7SdH7jPihPueM+L2XSx
	 wGO9kNWRBELcfEo/AuzRrJm5DedgWupS6bJs1y8P6KXYsd20WdQLaNDjKOcauwhDV1npm
	 jwNXM/Y/OSwR9kRdJ7ZwaFPoarfBrEVFVvpiPGfKx20H9HWs9HLmkIE3q2W5A4GS8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Do2Es2Kb;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B193A606A336
	for <bridge@lists.linux.dev>; Thu,  3 Dec 2026 00:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B193A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Do2Es2Kb
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so7333222c88.1
        for <bridge@lists.linux.dev>; Wed, 02 Dec 2026 16:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257495; x=1796862295; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUJE+zIwo1aVwM4gGxZ7uEY+qw3Q6gQolqTqi4blyp4=;
        b=Do2Es2KbVh5PabZ/Xb4SJPGJXOqmLgtdia3Z3KPTYi9hPBzMSCRmb+L7sBX2eeuahc
         j4FMoGSvkS99AtodnigsUsBaj16UEm47tHsqWV+tZnZVBu9H6AT2wcZGAE0wRoR0fNJb
         uBPB6tMUNqnbfBcwIiQtmjvMAl9u7BFJPC/xpMbfqED3X2zt3P7vMgDRcA1J769SBbja
         Vs6XKiYv1VqD9AzgMZxxqs1e/fBwme8F9OIeAydNnh6W7tZE8iDGp3YFMJknG6iLIz5Y
         MHXqr2iwADk4lQhEUXFWL31jV5DtOiq7eJWT5tzUdtXCxgdnzm5CpH4oFq+WjsOVp39Y
         POOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257495; x=1796862295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUJE+zIwo1aVwM4gGxZ7uEY+qw3Q6gQolqTqi4blyp4=;
        b=KFvvKK7ycJ9k4qNdQLK94u3HU0LWfU+tZn/Z5lAXAA8Epo/6vWrxz5+mYM0iEt+hxa
         LsYkI/ryJMuZiwuf2Zr+wF41x4hXI/rs4h3fyikGX8ZUrmGOsIjr77lA0CoyNhlF8Ghy
         32FkMfaHkCg90hapKetnoOK5zt/1X53e/s4RCcnRVd0HevoUikj/7qZv0A2u2ys6+mMz
         PV3YCASJGXpGJrspJydMucQ6Di9QFrJl34qaWhFYqdi5Xm/Xs/dVQeNeJXEqxOjtl+Cz
         x1EJcVk2XxmZ4tPa8pxWyWg/2Wn42JULiYt6BjXshv0BVTQ5Z0mm5OzbTDIG9WQ018M0
         4PVg==
X-Forwarded-Encrypted: i=1; AL+hErE6AJP2iGRtj3ai9OroI+kAHQDbs0bV3FoZE2lzDWLBE6eCS8rql0AuhGv58Bkl6fiPN+M0mA4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+pGeivJhRndpl4+hU8tuq+Ew5Wd2CWGpqRNFxNX7/yoolPDV94
	e0WExkm2tFtW85+35XpeLjVJxqxNE2HhxG3/8m+W0n+89SraWT01G8k40Mou4vKjwhY=
X-Gm-Gg: AZFdTZcq/9NP+qU13BOAG0D/7n6kCja1e6ud4wuRxIe3zzFT80uCyJjtkRwCqA1LNS6
	3fHv9o7m4Hm1CAZQGSHsGo+QAekHAjiSoiuUcKeHwL8q+QJDcU/acYIWAtm2KZqtXG9KNsvq9ov
	8B57fuz11uv744NHZJFto04NuxJNEiPVgpS6lMx8joPQZSjD0Z+t7q2Dy6ct6ujO9UvkHLIAFty
	W8QkEAhJBqUOCn/p2TlQoAmbeAyZk25V3GCvmj9yyLX1l9bKa3NGV1sOEXjfw5rxDm7OTPKMdMG
	gsdoRTNJK9a9eCH62PkNJeGZn+Z5xANFS4ekQWH0RheKnrmDJmP9IRD91vmc9gCUr3JcEfh9gjK
	yUbtc7AWNxT/gLOjXfGO5EvMzjpheblF3ooJT55moxIpwKxWNMQWhiNVfjOeGK40NBugvFpOCKD
	ub+DkBdAPDYQ07vNPr1Uachrl1zZO2FcPSIbJgSUXSbBw+Xn7vWIYrPuGxbSxIJbsXFXOUFJy15
	e0icgSbt5qoInyTxFfp8mJ/UcwkCbpFei5Cs5P1qD5d/TE6nInZ2MyEWbMWjpqGtZaV6X4y6Epj
	d+b6yWKjj4DJ4g5h3uQ7ExHXbl/vs7DdnHuhvWEimM/OCrYrktp4XOQw1ze/12Q2w6KlaYeY2e7
	I
X-Received: by 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr39558831c88.39.1796257494694;
        Wed, 02 Dec 2026 16:24:54 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm152631634c88.14.2026.12.02.16.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:24:54 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Jiri Pirko <jiri@resnulli.us>,
	Daniel Machon <daniel.machon@microchip.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v2 1/2] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Wed,  2 Dec 2026 16:24:50 -0800
Message-ID: <20261203002451.517879-2-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203002451.517879-1-koralilgun@gmail.com>
References: <20261203002451.517879-1-koralilgun@gmail.com>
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

nbp_switchdev_add() sets offload_count to 1 before it calls
nbp_switchdev_hwdom_set(), and keeps the count when that call fails
with -EBUSY. br_switchdev_port_offload() then returns the error
without nbp_switchdev_del(), so the port keeps a count for an offload
that did not happen. A later offload from the same switch takes the
offload_count branch, increments the count and returns 0, and the port
never gets a hwdom. An offload from another switch is refused.

On the current tree, only a port that br_add_if() is about to add can
get -EBUSY. br_add_if() frees that port when the driver passes the
error on. rocker only logs the error, so its port stays in the bridge
with the count, and its unoffload at the leave balances the count. With
this patch, that unoffload hits the WARN_ON() in nbp_switchdev_del().

A port that is already in the port list matches itself in
nbp_switchdev_hwdom_set(). The next patch makes that function skip a
port without a hwdom. Then a port that stays in the bridge can get
-EBUSY when all hwdoms are busy: a LAG that is already a bridge port
when its first switch port joins, or a VXLAN bridge port that
mlxsw_sp_bridge_vxlan_join() offloads.

Set offload_count only after nbp_switchdev_hwdom_set() succeeds.
nbp_switchdev_hwdom_set() compares the ppid, so the ppid is still set
before the call. The ppid stays set after the error. The next offload
overwrites it, and with the next patch nbp_switchdev_hwdom_set() skips
a port without a hwdom, so nothing reads it.

An AI coding agent found the fault in a read of the source while it
prepared the next patch. An AI code review agent then found that the
first version of that patch on the list makes the fault reachable for
a port that stays in the bridge. The refusal of a second switch, the
mlxsw case and the rocker case come from a read of the source.

Tested in a VM on dsa_loop with two local changes that do not go
upstream: empty port_lag_join and port_lag_leave ops in dsa_loop, and a
knob that makes nbp_switchdev_hwdom_set() return -EBUSY as if all
hwdoms were busy. With the knob on, lan1 joins a bond that is already a
bridge port, twice:

  ip link add br0 type bridge
  ip link add bond1 type bond mode balance-xor
  ip link set bond1 master br0
  ip link set lan1 down
  ip link set lan1 master bond1

With the next patch alone, the first join fails with EBUSY and the bond
keeps offload_count 1. The second join succeeds with hwdom 0, and the
bond keeps hwdom 0 after the knob is off. With this patch below the
next one, both joins fail with EBUSY and the count stays 0; with the
knob off, the bond gets hwdom 1. A local trace printed the count and
the hwdom. On the current tree, with or without this patch, the self
match gives the bond hwdom 0 and the knob changes nothing. No kernel
selftest ran.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change, this changelog and the reproducer, and ran the tests in
the VM, under my direction; a separate model instance reviewed the
patch. I reviewed the result and checked the test output.

Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 net/bridge/br_switchdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 10f3aea6a1f8..8de12d56452d 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -280,12 +280,13 @@ static int nbp_switchdev_add(struct net_bridge_port *p,
 	}
 
 	p->ppid = ppid;
-	p->offload_count = 1;
 
 	err = nbp_switchdev_hwdom_set(p);
 	if (err)
 		return err;
 
+	p->offload_count = 1;
+
 	if (tx_fwd_offload) {
 		set_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);
 		static_branch_inc(&br_switchdev_tx_fwd_offload);
-- 
2.43.0

