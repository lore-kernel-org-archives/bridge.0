Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438996;
	b=z+dW8++aUGA+1blJmNnKlVEhWxBtw6V7ZgyYiCSrr2++4x4V6sGYRdB265+P/1LNCPDN
	 rj5pxnQZKnC9AQ2+DuMBC5DGzjqV8wlagD91VNewo25kPJLQa1nEWx8zWdVw6qEAxD0PC
	 bRLJBht/piRN6jbCxeTBBem+Wu2pMNhpGHKwDKoJzmwYSiz016tN9D2dRdGySHog2Zp8a
	 ZobFtbmftdITW593USBuBDzCIYl+H3RPvSUYAsgO5oKVAkOukYX6L+G/vF1n1cHfOX6gp
	 kJO5sLf5hMn5JNr+L+mhZG52DIvZlebF9lxkmkKtAhi/9eyVbpi5UcbnNIBFFhcbxqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8rvhKhC1HZM46Mt6sL0oG/+VfoWdND08uuBs2UW+8QU=;
	b=UcDm0aYx57X9tbqMbQAU4Zcq+NJ5RpARn5x0tZWOvaD35p6JFd97wfIZGSbBkUPj8qZg
	 4JJbb7YonHU/PmY9K5vyGMeway8vOh1DtPAc8RmbCfdwhYdneQd5WYPXriR1qyBI9r7n5
	 gMrES2ZbkbukoWDNHk3MomuXwC4Mjw40moUDywylXYJeJAYhk24tw6Qq8M+fSehI6ShxQ
	 4on7BTT5kOqPpRskw5hk3yg9HfeGcr3YxUGaugM1P8ITOWAgB3EVqB3j92S1JzK0QFB/v
	 1kj1uLEabUZ6dguxE2C/8lkI8FmgLKS9graEobvfcKtnKlOpJ2u6OCQ9NIXo7kHjJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUTSyPIi;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F45606A322
	for <bridge@lists.linux.dev>; Sat,  5 Dec 2026 02:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F45606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUTSyPIi
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so2603356eec.1
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 18:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438996; x=1797043796; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8rvhKhC1HZM46Mt6sL0oG/+VfoWdND08uuBs2UW+8QU=;
        b=RUTSyPIiXyFI+KrL/wqek6GPetzxRi2jlhOA3FpqXlevIXdsC+H7t3S8Oo8AcCAjKO
         fznTo2HEm51ZAdIm8mY2bIljm3WHPlusE8EKe8Ad+KJ8LJiTjJS5rEsugMTjPlkXQLAR
         6x2zMYv4CRPXMlAwXHrDXTnoHpZAfB6EskELA4/RNmUbwj+Njuve5qiN6B+FRDU+Omgs
         vpUUWc6zyql0QCRHQLhDln3OfzfmA3YO+HyLgW62NMhK4OcHC12qWhj9R5zUKCKXGhR1
         ezr3RxpL3Rip5qrrwtyUnHsyyNDDabbTXBgE929Lodwt9aJeMhSdR/J1SFZ9zs65Jmhm
         5i0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438996; x=1797043796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8rvhKhC1HZM46Mt6sL0oG/+VfoWdND08uuBs2UW+8QU=;
        b=Qx7gZam7gjJWO3+BADY286Ib5VEHDXYsN3fEZLMDRKgjNw5YmzP2LtXP59RIsIWHHs
         OWbQUD/0i7JQ9Tdf4S/vVGSKSQ2K/m1RHOmNrrTs7E4IToJxSR7LR5HIyonntq5t/D4m
         tPpv1S2JfJ0goP3F6fYUXGmVhcAEIhortJpkF07NLnYPmJHQn1ukhufx8yhnS5IorJrI
         /RiSK3zlANzaIW261k/8uH0DylH1C9sc9lMA8/k2rAnarKnTDAt+A4LPxiEQkHL6XBzL
         z+CQ8GBp0Po0iNTxVkgZA+uH6OJPpCdT97xLHj1zoVJT22n5zFSOvBl8MV4gg65PvjuX
         0E+g==
X-Forwarded-Encrypted: i=1; AL+hErHIF+BYSyxW9NjIPwB2mSjdHXGqODpUNC5bxElmFWE98fhKW32IQazyb+qoc67w46ObEjv7FiA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqQKISsfgljxnGAvg5B9TwINoTanAp7kLAej38Sl3dCO1HqneR
	bxFiUigBU5as2bnKopdMXvxlx5gBafFwB0HhZaNdl9UYx/KYtag49Y74
X-Gm-Gg: AZFdTZdhgLUX5qbT4j3aTuW7t7j6XyNRBNCLPG0KiNkSJjfGc9QzzECYsfylEbzWQ4F
	hibl3B3fGC6t/hJvau0UuODKEelYvGlLtg6bW3EKP4ranu+82UoNbzMy8XRXWaaO1kC+eplc9zU
	dMUHFagzpiJtyRMRBE1BWlSWOUusEw8D2P4qzUSxXKj3qKSTd/h4sX3UVIpaiLxxOKBX0t4rKdk
	CFRHAPAkxu6g/E9BJqDn+xMojiUBNQCRO3MSSMi/FJTyrkGqOgczFtJZhYWEvVBtrkwtSi/z7cv
	loIEgGQCElRHjfDc+pGef2r6CjgIEqWVGNwiQViNVzGe/4J5p9Lw2lnYPouHshbB+4sA6JB0S6m
	w72bN+8yH4rDp4i0KuZrS3FCLflS5djoQ++WZkVaiidS/wC8WGAYWVsqJNDyoYE2eND9MigKUBW
	kBce2OnbjIi7lzPG5RzyUaFeMRG0Uhg1t9RrBu7Q0FP8rOwWzFCVaoooLDV0lt8ozSlFqrfEr52
	xAnzGTf9ZMzNvXaGHU+yXH8cm3EYNISZIIo1nzUrZL5Zr3/2h79pAqket9pGWv8+2nzLws1DJfJ
	E8tR5SsfTlmNzqywj02gNlFm779xXKC52uMdjt4uYrHWV94L78wIGet7oSUPiHfuP+OHvM7Y/Wl
	yjw==
X-Received: by 2002:a05:7300:e122:b0:387:45c1:ddf5 with SMTP id 5a478bee46e88-387520b0f23mr3559123eec.10.1796438995567;
        Fri, 04 Dec 2026 18:49:55 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm17797155eec.10.2026.12.04.18.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:49:55 -0800 (PST)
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
Subject: [PATCH net v3 2/3] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Fri,  4 Dec 2026 18:49:41 -0800
Message-ID: <20261205024943.3657727-3-koralilgun@gmail.com>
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

nbp_switchdev_add() sets offload_count to 1 before it calls
nbp_switchdev_hwdom_set(), and keeps the count when that call fails
with -EBUSY. br_switchdev_port_offload() then returns the error
without nbp_switchdev_del(), so the port keeps a count for an offload
that did not happen. A later offload from the same switch takes the
offload_count branch, increments the count and returns 0, and the port
never gets a hwdom. An offload from another switch is refused.

On the current tree, only a port that br_add_if() is about to add can
get -EBUSY. br_add_if() frees that port when the driver passes the
error on. Before the previous patch, rocker only logged the error and
kept its port in the bridge with the count, and its unoffload at the
leave balanced the count. With this patch alone, that unoffload hits
the WARN_ON() in nbp_switchdev_del(). The previous patch makes rocker
fail the join, so the port does not stay in the bridge.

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
a port that stays in the bridge. The refusal of a second switch and the
mlxsw case come from a read of the source.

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
match gives the bond hwdom 0 and the knob changes nothing.

In the same VM, with the knob on, a port of a QEMU rocker device joins
a bridge and then leaves it. With this patch alone, the join succeeds,
rocker logs the error, and the leave hits the WARN_ON() in
nbp_switchdev_del(). With the previous patch below this one, the join
fails with EBUSY and the leave gives no WARN.

No kernel selftest ran.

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

