Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434307;
	b=W74BjNVuyeclvMJJLj+Y0oT0VFbpdMTeiZ865JCzwFzVilMji6AqIc1ZybS0EcMLYi+J
	 W2p2p3RMy9gsFvqGDuQSc50gxlSh8zfuurWYgMrYgW2RWoqwqLA3scA9g6gdAFwYF0yCP
	 AWrP8I+dQiAQXbm/erIEiffO9MhxAL/Kf1rSNH5rfvP8La66TAMdIh/KO7swH4hxEIzIn
	 rrUNTmk8gPCTQJJBBgOmKXIaS8SJGNJGAxC26Lk5HtYfddKFLwIgpKbLORLcILjOLxXfs
	 tt9sN64As3d+4wWQ8naBlbtRMR9+1otM6BJUBmk/C4gWM/FW8k885AIsIXM4i6RbgwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
	b=hzhszld7i9YhVltrJ5uGbJ191TqRd3wc47/7w0jajy1+Pqv1XsqpHlc6qZ2rwEbny9uO
	 mYKX5qs4ekFX8uMPXDrP7pIEG9BrVymGXvPnqp0f0BE2IBJwMXTQrI+/gmVDEIOSeOO6G
	 SHtoBeEJyo5clRlEvOSdHNrz+2j+HvaTkamVO8PL3wAIyNPb2UoHES/bcVIpT5ImQuTMe
	 319Qa8eu8YHIhoYphkaKqU/i9F2uFPjvmSkfv5dfvSBxAiUfYXxKzd4DJMqpe86vjL+zZ
	 fyTtqfrJnnJdXmIY2FqLbNlxaNCsjGfklOJjUCr6vO7l72FvDc+T2aHgPOVpwcswiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCJA7Jvx;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CE3606A32D
	for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 15:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CE3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCJA7Jvx
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1363693b3a.0
        for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434307; x=1798039107; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
        b=qCJA7JvxTWPGcV2zh5URfzLxYzMp/2GWhcTaPxvw4rrGYDkK8HvuqMIImfNqjOtAtU
         v0Xixc1WgJB8U/p4Tcc0q498xJLHZTMKvoSpmT4uV4FGWdUQROcrRr9LG/Ual9zgBs0N
         H7cxCB/z+Zp+sCyS7MBlKWECDc1vLlvqs5kWzC6uv5shHWd9D28mQTjomfSDjnUI5qiY
         QL2CHdLah6dtQNiW9z/+BT0lrKnUcM63RyEqJkenYR7cy4dk47/LnUx/iE7EpcRhPzKl
         ou+E2XqE6UCdIc0Fbxu5nUM7u9LAp3HVf1PFfo2iKIzHl2EWd26Ya4QubXNCQ7A+CQ+9
         k4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434307; x=1798039107;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
        b=WV193Ssz3TeWYZ4wvJqQ2RrSDTjjWdnwSBPcF+YPBneXyL/jPgUEPeU3z7F+mUm98v
         JSQ1oTpQaMpRKNpAgIg1lJ6ww3A+tR/cHShJwy4OLJ4YopqMyvfQ4ACM40CyJqDuHw0/
         4EGt0KDRFjzKBSQBAJpQox1b8chiDs2fehCfZHLE6wlA8OlQ7rWl1Sq8WMHYXhackvPr
         klVVo8pFIhbJQfavbPMdbmNoPpAEstg+I1uEYLf/WCBGAPj4Gyyh4XZ5nwWIq46YceOo
         D2Fejyu0D3w2zPXKE6H6dZM0Rnrd5+GIMD0fcFqWShT6/1/MPHfj8SWC+BYYJGcPHprC
         q90g==
X-Forwarded-Encrypted: i=1; AL+hErEZF/51OrUaDJlAtsLEhAr6d8ZAPjB5JOf8JhyxsjKptknz6YUiFE1X2NSLQWra4EZMfdUrIKs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFbITIg4ypxLgz/mfFzpktDqgb4CMrAqIziyC8Htu6gAcU9Acy1
	C2WIfj5y78WmC/zPmeeUpYnkGZDpGL0kWZdY9iFfKuA7kRTGtj6rQ5hR
X-Gm-Gg: AZFdTZeEYrCFxfX7e+zY1Ll8ePoLuGbiYSmPmshrLa30B5vvHcjM4qhmA/rlxhp/Jws
	57EJAXtasdpu+hpzKy8s3TfHiJSYFXbF8XKFx01a8v5ZhI8EQ677OT6M3zoCWw56t81+xM7S8iT
	Avrxts1QMaDHjGVLriPs5xYdRVVyO9NekCEjkrvdddJwNcwF9p4htJ8ILXkUdVo4g2sn27XgiHB
	zD5gDKTivGkA8wYa17H97L+cSUTlIeFRxySexJXGSLFwhGmEdnRR+a68J7sg2S1TIGz1qfVeyp7
	PT0uc/qE2u9mcHRbposK2y3bhiBL3ATx/w1rpcBYpui0TzBv/ZV2pEZ+KzjcnynheZXGueXxmbb
	ZA3bFOCkac3Q1rKwE1izfc69N3GWKlhCboiUDqL5MIISjTylLl/sO346fyasp0u28Dn5lEHS4JD
	5hDsQVIt8ie/gCGRDQ/5NjW7E7avLE+CcCOpyk3QKrUneD6YZA5Twboc8G5fCVEdJCF/6pS8rIE
	62Z0KdQoogukpE3qwL4UYIvsonOnXYmzjrv5QPh/MiH8e3/PA2XHktuLeoUEfCAJy1snxH6BWKx
	oWq4Sl1kRSRf9i90T6tQLn699oyFEFxNHhbemcKgp8dmlPXfgsXB/tV694OwKPHPQmw5qwXFyfM
	Etha/8pEejE7UB42Hudk3H5MgMA==
X-Received: by 2002:a17:90b:534f:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3b953f5dea9mr1567904a91.45.1797434306536;
        Wed, 16 Dec 2026 07:18:26 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:26 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 0/4] net: rtnetlink: Check request credentials in link operations
Date: Wed, 16 Dec 2026 23:18:12 +0800
Message-ID: <20261216151816.29692-1-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Some link operations require a capability check in a namespace that
only the driver can identify. The driver has the device and attributes,
but it lacks the original netlink request needed to check the socket
opener's credentials as well as the sender's.

This RFC asks how best to pass the request to link callbacks. It is
based on net. Please hold off on applying it for now.

Patch 1 passes a borrowed const skb to ->changelink() and adds it to
struct rtnl_newlink_params. It makes no policy changes. Patch 2 uses
the request in the shared cross-netns checks. Patches 3 and 4 cover
IPvlan lower devices and MACvlan broadcast queue lengths respectively.
The RMNET bridge membership callbacks still have no request skb and
are outside this series.

Why pass the request down?

A blanket check in rtnl_changelink() using ->get_link_net() would
also cover operations that only affect the local device. For example,
MACsec distinguishes local changes from requests that reach the real
device, and MACvlan distinguishes shared port settings from local
attributes. Geneve and RMNET do not provide ->get_link_net() here.

Of the 23 distinct ->changelink() implementations on this base, 16
use the skb in this series. A second, optional callback would spare
seven implementations but leave two interfaces for the same operation.
A separate changelink parameter structure would allow future growth,
at the cost of converting the existing attribute arguments now.

I'd appreciate feedback on three points.

1. Is a direct skb argument preferable to a parameter structure like
   the one used for ->newlink()?

2. Patch 4 moves the queue length check out of ->validate(). For some
   malformed requests, this can change -EPERM to -EINVAL. Should we
   preserve the original error order?

3. Is the interface change suitable for net together with the fixes,
   or would you prefer a different split for net and net-next?

On net 4f5fcf28ef40, all 22 affected C files and wwan_core.o built
with Clang 18 and W=1, both after patch 1 and after the full series.
The two alternative interfaces were compile-tested only.

Runtime tests used a separate Linux 7.4-rc7 mainline build with this
series and other fixes applied. In QEMU the Geneve, IPvlan and MACvlan
cases rejected the previously accepted requests. Ordinary link
operations passed. The tests used implicit netlink destinations.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

AI tools assisted with the review, patches and commit messages.

Thanks,
Yue

Yue Sun (4):
  net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
  net: rtnetlink: Check request credentials in cross-netns
    newlink/changelink
  net: ipvlan: Check netlink credentials for cross-netns lower devices
  net: macvlan: Check netlink credentials for bc_queue_len

 drivers/infiniband/ulp/ipoib/ipoib_netlink.c  |  5 ++-
 drivers/net/bonding/bond_netlink.c            |  5 ++-
 drivers/net/can/dev/netlink.c                 |  4 +-
 .../ethernet/qualcomm/rmnet/rmnet_config.c    |  9 ++--
 drivers/net/geneve.c                          |  5 ++-
 drivers/net/ipvlan/ipvlan_main.c              |  7 ++--
 drivers/net/macsec.c                          | 10 +++--
 drivers/net/macvlan.c                         | 41 +++++++++++++------
 drivers/net/netkit.c                          |  3 +-
 drivers/net/vxlan/vxlan_core.c                |  5 ++-
 include/net/rtnetlink.h                       |  8 +++-
 net/8021q/vlan_netlink.c                      |  6 +--
 net/bridge/br_netlink.c                       |  6 +--
 net/core/rtnetlink.c                          | 15 +++++--
 net/dsa/netlink.c                             |  4 +-
 net/ipv4/ip_gre.c                             | 11 ++---
 net/ipv4/ip_vti.c                             |  6 +--
 net/ipv4/ipip.c                               |  6 +--
 net/ipv6/ip6_gre.c                            | 10 +++--
 net/ipv6/ip6_tunnel.c                         |  5 ++-
 net/ipv6/ip6_vti.c                            |  6 +--
 net/ipv6/sit.c                                |  5 ++-
 net/xfrm/xfrm_interface_core.c                |  8 ++--
 23 files changed, 116 insertions(+), 74 deletions(-)


base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
