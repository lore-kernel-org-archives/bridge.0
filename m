Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422848;
	b=SaqlPf1rBWthbJGiGJu3vjoMtGj8UyaK+G/KkNGuoEy5tSBXZLkmmPGOv0o2RqKOJg9h
	 gOmXx1HGM1EMMhboEeyUFJqnoxBFM7133r7mx+PQUkoLqx8YcN7CRi++Eq2rFDeeI+Itt
	 whj3+HAazGKaPvSKqzVrSkrLrqb6jKn2OO0BvyZtGHbQtP0LRyrVvSP1O6zD4XEnLFurD
	 8NNbbSGg0wxeRo4SPGFsbT5JV09bnyas9x6I1F/eb1Drt4VmLSeG9Yz/k5itb08TxssYd
	 3MOSRXxvK6K431Dyq8DOI3G9274Amxoc7kVC806y0WYQmsRZXbLr5z+2YZsQoT4fToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GWshcyLTniTVXhDuHDp+47NH9iBFBWAWDwPEe4CEa3c=;
	b=b22l8dRJDX6MnChc4ufblXTyv8xUEnBwXfDoFtwBr0/wHKQYOkziK/kDS5+u1cbc7M8x
	 TfMTJzMDGxANw97doXl+3dVM4gJF0yuP5UZodns5UaY2mRZY/faIGmz0zYRY4RKYVVOI8
	 /R2J/aOitPS7sEocsF1jjm25RCj8W0p3x49AAGkfv0+4Q+MVV+RT0Y3My8owbfd1S4MyR
	 8/Y+z65fjG3W4LPJwnIhXSfpZmXN0WoWnH6tm470QKdYtbrxPJ85XGfRd9o7ZIQemZxad
	 8gLZTvsxBce1pfkjctMU6kT+3G5mf7xagOftw9tUFdvsgQ7kecwhNqzgkbe1pskSTdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NZ7tmMsc;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66399606A33C
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 22:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66399606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NZ7tmMsc
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c54840de9ddso3572266b.1
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 14:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796422847; x=1797027647; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GWshcyLTniTVXhDuHDp+47NH9iBFBWAWDwPEe4CEa3c=;
        b=NZ7tmMsck1NGblQoCuFad7xi5HV3az3WpfkVUkAljNbE/Uvw8ELYPiltbm17l96CEK
         jm1OV8TCECWxEMwLgXzqIWyYNVAiGCwfnDu4jR9U9QCEK5Kyc4z5oor+V/86RIBu4t7g
         EF/3EKhVIkKrxcblO+4YuJPA/8NUk3NwuuzYDg24ct0jg7M7PN/aH5YAekmGhHoRKm/f
         76y5q9+s6IaUG1SzyT1GD9nVWx1xKqZWsym8S/oO0zuGC36ujxz/DYuax3Nb6/rAsEq+
         nnHXAJ2nJw/gEP0UIU22aTnRUAVbt6Nfp9S7/ERe9TvWe0Sf6aoX0VA3ChxMPBurSKed
         QGjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422847; x=1797027647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GWshcyLTniTVXhDuHDp+47NH9iBFBWAWDwPEe4CEa3c=;
        b=uGzsra1ZsZciOS1bbGIcQJwMuW96+HPl7AjlAtTI7o9SO5vSF1LLv0sU61fNi7BArD
         ZQyCK3TSJO+hkL8NC0YRhhI45/YG2UqpHUC8+zDfSgT0vACyPNyjKMl2OpPFGnaw7Sbk
         LIlVZRIXGmYUBVIhmKFATvaOxtfkTEYaSQGDnqRDRctngj7XFNwvKFQzEjGTthEM8iLV
         GGifTU0ByrO3dRYXFbSoxMQmsfuR33SaiStF3YIWie/eSjtWsIQeo51qGfeFH38+mDG6
         mx/yYSTWaGXy/XBq04wB5TKL5rCHJRWJTn5Nc+qn8wk+KENiYpfaOxgW8KGJZS9jTLdI
         F0Bg==
X-Forwarded-Encrypted: i=1; AL+hErF0JLyA5uFbMbpBybrKmp8l50NKTAmUz/FODMykmrKchV2lKGDDliSBXHlIZT+xXCXhCSH7Mhg=@lists.linux.dev
X-Gm-Message-State: APuU4Z8NAhGRLSDc91iB//QJEdymPW3fnCYL+nB4IDTLlrgRLMiBX68N
	0kW4I9tEUVO0rWj/BIKl+sdbDyXOKmw9o2Td68wavwzxvHr8Ykqn5Un7uPKasp9buw==
X-Gm-Gg: AZFdTZcm/y+HPk3D0g3K13nbBvj0PEjnWaeNJKGdPvzqSoAJ+lZoWRr8fTzDPwGzdUC
	GW+LhKmaxNuxAyPkgcBF2TRReaPCymlF4ZmFb2TdYzv975hrridG5qDZcXII4e4kBkm+PTh1g21
	wFR3Ba5yUOuPNCaCkP9i+Sj6vyBtR2glBxFg6Fc5YHOKEo4/0Spyz2maQ+OX9GMfJsKs5VkOVRk
	6bDWC3jp9vtDo7m5LW3xm+S74p56OYFanq4NNPl79YefvHVTPay4y6OGi6dpco7vNmdDFlOzwBF
	3DEAG2TcBp2UzCtNClEht+ejDXmYKRmyk5ELd7a98xzEIIK2PN9o/ztKb4TnmPOoYLDzGOPCPGZ
	aaWoHm6ornVCu22P9y3ygCkq9iom17pmTMAVgVfS+2a0SiRCL48UjxDX5MZUkGYm3+bPBvWgbEW
	egEEcbwjKlObA8Q0qWqhlwjw7jhlr4tFkI+X+C9ORMVzjN2nlTuvTUFMNqC40gqA+h05BI4u3mf
	AW/GiUmjeFgcstgTqHUMcUGwHSSNdnru8Bop7x0On+5Hbz0wqaEI4lSfkBgO2DPsFQZnz7nZMNc
	Iom2AYLp4JH/QcYYWCCsiiSkh8xWMxI448CiDcH27GOYevvV3wSi9ou+jCZPaTZW8e3BolIohLp
	ky2iYIPYsxqqNg5GIyHRHu858r7grTWa5p07OltfoA1AIQm0X8zxyeFHNaFGFhbbb7ftZ4/H7gX
	inmf+rHmSzh6bbL9NoCPktXYzY7AAAKK5BCmEHpuj4jJKT3mzBc9k7sv+wo877n7cI+IlrJHUVn
	C2Wkv9GhtYGI2wTaMbTozBNu9+/PsUvRa+M9kholTMqVIB0sVsWISzjMD+zP51INBWZNiK7CBmz
	nGzIsALAX7uCiwYwsNcLIXxBlTbNJkZeFNFqG9M+IA==
X-Received: by 2002:a17:906:e290:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5272555b0fmr113709766b.9.1796422846834;
        Fri, 04 Dec 2026 14:20:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffac1sm170779166b.52.2026.12.04.14.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:20:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net v3 2/3] net: dsa: hold the device a queued FDB event is reported to
Date: Fri,  4 Dec 2026 23:20:44 +0100
Message-ID: <20261204222045.214014-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204222045.214014-1-julius@bairaktaris.de>
References: <20261204222045.214014-1-julius@bairaktaris.de>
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

dsa_user_fdb_event() queues an FDB event on the DSA workqueue together
with the device the event was emitted for (orig_dev), and
dsa_user_switchdev_event_work() reports an added entry to that device
with SWITCHDEV_FDB_OFFLOADED once the switch is programmed. No
reference is held on orig_dev. It is a DSA user port only when the
entry is on one: for an entry on another port of the bridge, which DSA
installs as a host address, it is that port. DSA flushes its workqueue
before one of its own ports leaves the bridge, but nothing waits for
the queue when a foreign bridge port is unregistered, and a work that
runs after the device was freed reads it in br_switchdev_event():

  BUG: KASAN: slab-use-after-free in br_switchdev_event+0x41b/0x550
  Read of size 8 at addr ffff888004d00000 by task kworker/u16:0/13
  Workqueue: dsa_ordered dsa_user_switchdev_event_work
  Call Trace:
   br_switchdev_event+0x41b/0x550
   notifier_call_chain+0x9a/0x2a0
   atomic_notifier_call_chain+0x5a/0x110
   dsa_user_switchdev_event_work+0x32c/0x4c0
   process_one_work+0x8e1/0x1640
  Freed by task 139:
   kfree+0x1b7/0x550
   device_release+0xca/0x250

Hold a reference on orig_dev while the event is queued, as mlxsw,
prestera, sparx5 and cpsw do for the device of their deferred FDB
events. Unregistering the device then waits for the work, which does
not take RTNL.

DSA held the device until commit 425d19cedef8 ("net: dsa: stop calling
dev_hold in dsa_slave_fdb_event"), when the report still went to the
DSA user port.

Fixes: 93c798230af5 ("net: dsa: call SWITCHDEV_FDB_OFFLOADED for the orig_dev")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found by an LLM review (Claude) of a DSA FDB change of mine. In QEMU
with KASAN, with dsa_loop given FDB operations, assisted learning on
the CPU port and a 500 ms delay in its FDB add (test-only changes),
deleting a veth bridge port right after an address was learned on it
gives the report above in 3 of 3 boots, and nothing with this change
in 3 of 3 boots.

v3:
- No change; rebased on net e9d78fc6741a.
v2:
- Rebased on patch 1, which changes the same exit of
  dsa_user_switchdev_event_work(): its out: label is above the
  netdev_put() added here, so an event it drops still releases the
  device. NIPA could not apply v1 after patch 1.
- The message says how the bug was found.
v2: https://lore.kernel.org/all/20261128133503.3887987-3-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

 net/dsa/user.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 81f0d3901209..2073129b9f87 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -35,6 +35,7 @@
 struct dsa_switchdev_event_work {
 	struct net_device *dev;
 	struct net_device *orig_dev;
+	netdevice_tracker orig_dev_tracker;
 	struct work_struct work;
 	unsigned long event;
 	/* Specific for SWITCHDEV_FDB_ADD_TO_DEVICE and
@@ -3697,6 +3698,7 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
 	}
 
 out:
+	netdev_put(switchdev_work->orig_dev, &switchdev_work->orig_dev_tracker);
 	kfree(switchdev_work);
 }
 
@@ -3775,6 +3777,10 @@ static int dsa_user_fdb_event(struct net_device *dev,
 	switchdev_work->event = event;
 	switchdev_work->dev = dev;
 	switchdev_work->orig_dev = orig_dev;
+	/* The work reports to orig_dev, which can be a foreign bridge port
+	 * that is unregistered before the work runs
+	 */
+	netdev_hold(orig_dev, &switchdev_work->orig_dev_tracker, GFP_ATOMIC);
 
 	ether_addr_copy(switchdev_work->addr, fdb_info->addr);
 	switchdev_work->vid = fdb_info->vid;
-- 
2.53.0

