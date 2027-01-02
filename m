Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871274;
	b=ervjYr3FTGQqk6T8hqyePHuOXJQRmoR6dvrLwpnNxpYM8DNgpMwfhcnK9l9sQVGxJlKU
	 au44wefJ8ZAhfxH3XJH4YxMryLXdVQUjbuiJIon6Qz7B4lVbAT5b/5l16+G4XA0/fbacr
	 HjzUgAnojXPp+ByQ+V3snJQLwNiVzUYczTapjrRIGYNQfXTE3WvOeN9T1Oiyw6J/DX8Zt
	 BdQLRpR7GtWZnUMRIrs1kv3eruujBP0+KFPc9ARA0HpF5cuaMkBvAxWrmfPLR8HBXfYwu
	 E7Yk/9G3pE2hwJwQBWZZ2lfFqInewQxnLO6ZXXAB+eV1r1OqFF8lIhwqlkoorqs8gyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZluFg5ueu24cpMCYTsg8W3e9/Visz6pGwj5zGUwXp5M=;
	b=fMK/+YNJjAj6xWvwvqqonGrGLUNMDiul8JQ2ZSkwXzT2UohXx1tDB5Huk+bTWXeQFSt0
	 N3G5DYGPOyFTIFORI9yYqX51i0V/xGLuAj8PqXQL8NS30ZJmumFCBMCLmJXhjosDq753j
	 0Joq122bczJeOBYuY0TMonj14t43FggezeKY6BcX4ARTH9ENsQRNk3y3gw9CFM+/Bkm/p
	 L2cKIgwX4bcLltK+umH6OhHUyVFlGaK8EfE9rJKKi22Vlz5kj95rtppk8g6jf0xt7DLej
	 eERn/mALmD1Qu46QpY4R+sdQScxt+3gPYC7XVb5iUYKNSKtGT1eB0hWhs81ENP9Bv4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKQfV0Ci;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423A7606A683
	for <bridge@lists.linux.dev>; Sat,  2 Jan 2027 06:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423A7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKQfV0Ci
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so4555641b3a.3
        for <bridge@lists.linux.dev>; Fri, 01 Jan 2027 22:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871273; x=1799476073; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZluFg5ueu24cpMCYTsg8W3e9/Visz6pGwj5zGUwXp5M=;
        b=cKQfV0CiVcyc6PiddjJWKc+dN1Mdg3Iu9HRpeUtMRC4ADGrRQ3VV5lMBUtqbDK+Uyw
         v4MYv1VU6VDLAcO97ZO6qetxoFDMyfGPE6JpOP2T1ahEDlCMo2ZahrRcbGSoaewDZTvw
         t/TfF1XaUM9GiCAx0lRrqSgVvRkRaBQ0bTeMTsMi+F29hYePXF8yOHpvwKNOIHKxNgbI
         x+JS3HF12G2MOCwMY/gA97+4wYHnxZ5AlFz+JzWXB+Pj4uazGZetWoTSD4VXz2KUSn67
         gjotbzfNtGkm8xOHTPObEL+6vKS21MyH2JigfMQz74vnYgfWX3nwA7DIDycziWgEc6Wm
         bfIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871273; x=1799476073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZluFg5ueu24cpMCYTsg8W3e9/Visz6pGwj5zGUwXp5M=;
        b=LAGTDJr+w8j6mamZTdMv0iHf1OkWdIXVHtEFQ/MBNgMIjS4T1J9ORQ5yp2z1httfqB
         BjlOFM1quVw6oLYhgYspw6ET8Hizck30OOSqDpL3hXpndUbHr4tNzQMdMVdAM7l8a12z
         tiFUBil7ffAMqCanvJQHN0m6k/fkFVQV83Lo/80oCQwquug9V0PrhXX1X0NUAiL5RkRC
         kD7M3S6KfKhAcDGbYMgW4owlgw3vUntOLJddiJRzWDvPzG/7dp72/ZZ+jvhO1wv3Jo8Q
         RdYicFdqcPIGRxiSNV3AQTzXaR9cB7WcvrN+dOONoZzx/mQgIvVbTGgPGVMA0vCGgLLV
         VXhQ==
X-Forwarded-Encrypted: i=1; AL+hErESYJGYymlYD9q/+CJuThWPuT8ZfLQmEDy1+dUMTIzDQ+avFxvWiHY2knM4ZoZGknp7Cr9j8i8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHbbBIFsjMuNUPoWBZTM+Sxf+FFP/MlEGk3OtyR3G18bHOibigB
	fNr0D1zIk+BHLAnnhotqNHDWMKl0L5eEbq0UziyPvRz6I6bFYtFwldup
X-Gm-Gg: AZFdTZfOBKeG0mB/mDw3SbponjYqbmPxQZjAKM+urEJnG0Y4jom8+X0hN/qJ6lOsQwy
	B+lDzzvG5kl5pzuBU86tOPFnwCSQ2OPVSqiuUVYYLkT64aZcDVHO3wwCU5Leum2iOS+v0Nu41g0
	O6CO5mqI4llXH6zHpry5eC58Mv6smIV2t/3i+guGE05jgDIn9BIjlK5vdfoRpJDWGWM+DiXg/J7
	katsujtD1HXIQGIAFteqgwRwYD0fS0SRh5Pq0pQXotzjqYyXeJ7I5b9mUfbpElrUqOdOku+ObUA
	lTFJT7C0is+sDZb5fQZtiubfBZMh2H8IfqEfAXsJkl4Abh4SmG5adJq/JlEUCYW+ML2gxLdfSTk
	3ba8wnDfdgT4v0uIEhh/6eIlnE5PcghvTTRaQjBhgBKg2uDeHk4zqUA7tIXpmKcMNU09L1wcQ/O
	f31j6Kg+5AE40fJWOQVfvZ8pI6AV8Qo0/+iR3nyLsgi6QiGP32RpiNiXESXadh1X/FfbUFlPcUF
	LZgHCeQEiZjngyKJTUPfeHlFtypVFxv8SIo3XL8vOisJu6XZRLptXN951ruL9vJati+Mh3UklzN
	6CG+rVx3BHZez2mUUo0il9wVxOLK+Rom5/0kaAjXf1caGEcxPUCR5sW1Y7BLYgJM1NkB7GdsbyP
	Tyi2Dsb6JcMU=
X-Received: by 2002:a17:90b:5548:b0:3bc:631d:27a8 with SMTP id 98e67ed59e1d1-3bc631d291amr15949816a91.29.1798871273446;
        Fri, 01 Jan 2027 22:27:53 -0800 (PST)
Received: from abs.sf.dndws.com ([50.47.235.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm28947799a91.12.2027.01.01.22.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:27:52 -0800 (PST)
From: Tao Gong <gongtao0607@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net] net: bridge: reschedule FDB GC work on STP topology change
Date: Sat,  2 Jan 2027 06:27:52 +0000
Message-ID: <20270102062752.62114-1-gongtao0607@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When kernel STP enters topology change, hold_time() drops from
br->ageing_time (default 300s) to br->forward_delay, but br->gc_work
stays scheduled according to the old hold time. Stale FDB entries may
therefore not be purged during the topology change window, and become
valid again once it ends.

Since commit f7cdee8a79a1 ("bridge: move to workqueue gc") FDB lookups
do not check for expiry either, so traffic also keeps following the
stale entries during the window.

Schedule br->gc_work immediately when topology_change goes from 0 to 1.

Observed on real hardware: after an STP failover, a unidirectional flow
to a silent receiver stayed blackholed after STP converged. With this
change it recovers along with bidirectional flows.

The issue can be reproduced on an unmodified kernel. The last command
must not find the entry:

  ip link add br0 up type bridge stp_state 1 forward_delay 200 max_age 600
  ip link add p1 master br0 type veth peer name h1
  ip link add p2 master br0 type veth peer name h2
  ip link set h1 up; ip link set p1 up; sleep 15
  bridge fdb add 02:00:00:00:00:aa dev p1 master dynamic
  ip link set h2 up; ip link set p2 up; sleep 15
  bridge fdb show br br0 | grep 02:00:00:00:00:aa

Tested on net (UML) with the reproducer, which fails before and passes
after this change, and with the bridge_stp_mode.sh, bridge_vlan_dump.sh,
vlan_bridge_binding.sh and fdb_flush.sh selftests.

Fixes: 25442e06d20a ("bridge: fdb cleanup runs too often")
Fixes: f7cdee8a79a1 ("bridge: move to workqueue gc")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Tao Gong <gongtao0607@gmail.com>
---
 net/bridge/br_stp.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f155..dfc661bb2881 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -696,7 +696,11 @@ void __br_set_topology_change(struct net_bridge *br, unsigned char val)
 			br->ageing_time = t;
 	}
 
-	br->topology_change = val;
+	if (br->topology_change != val) {
+		br->topology_change = val;
+		if (val)
+			mod_delayed_work(system_long_wq, &br->gc_work, 0);
+	}
 }
 
 void __br_set_forward_delay(struct net_bridge *br, unsigned long t)

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.98.0

