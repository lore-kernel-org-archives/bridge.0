Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126396;
	b=VUYW+sbFf9C3MyC5ZkhHOM+RQD2tRWpPHmvuoVUhw/qAMBeBEMoMA6hKvj0gOgvpjONk
	 r4wJCkatiKwwMyCwRgNbGAAQlpgu+jP5rAf2ghT5Y8iFvMPHWWPF2WcUN0dj+aU7Kusqo
	 sayLJoYFY5bcAC5xhxDrHxp1CqMoaMgOQdKPv6iJWN07VLcQW4SZkRpcZt02m6h7tSNvx
	 +gDAZysjSPSfmon89StYvSEer6vT+4ZQDkQfktbSqsSnL7zi9psp2OXbXuSODxeKq9ft5
	 10R3ScpInxNXTr5/p3XDRnWy3qz/71zVHQulsxbnKAH+Oo5xuQmR6mfgtkO37QledTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2B43NpGPe8HJUNuQfGGICZ6nqPGMvpGxWxMxfbT4EuU=;
	b=EhpF7LT6ieW5iAEyviM1cyND9DZx7g9eRSRU3v8IkAYLo1NIbhRqo4TQVwT8dZ9TbGnO
	 +8BoCTZQp47ZpNa+e8JqyHNEM5V4GBWvTeUih1Q7zwNx4D5gK/WvBciudA8ox7g0YKUKx
	 sgkgkX0VBw23vlezQJjn408YGsvh7AX2zpgv+QQejTOiXTLjKa4HZILEJVAkleDdJdvg4
	 lFnHZbOQdyCurFK0lsWTGPbAJ9nzT5NHePoSxeNG7KHhDMQGN1C7fWstjDRPRr0rerbf/
	 2/Lv43C5Ldf1EPhGE5Yo/31im3HYdFqkBxkie7zP87FiblK9LDsrRKBodKHlepLYEOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MpKYMgG0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E408606A325
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E408606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MpKYMgG0
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 407FE200033;
	Tue, 01 Dec 2026 12:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2B43NpGPe8HJUNuQfGGICZ6nqPGMvpGxWxMxfbT4EuU=;
	b=MpKYMgG02bPn8LB51CPnsYAclr0+jwnn8e6UaJpEsslWBTir+rIn6EMMEHPfdNssnW/ucv
	hCwHUTHGqb8z5sJ0KJrZtS9jSgrK8NzSsZnHezlXQQRati///r4le4ySwsBIBYIYtNfwyo
	DRawLmpJ7BMHScR8ALxWJfILEH8Xhevh5ir09TLyOD0xy9AUht6qEyrDCcu9yFUxlF7ATz
	i7P/51krCJVTTf/FNeuwXTYu5R19iRjNARPS8TjkUsHqLp7j/XDZFAHOZbS0JNW2remK7Z
	K7qG0I0g8S3hJ/foxpMuyiWvx2pHSHJ+EoGjIq5IwrwBJ8AngC2ixIIgM6vd0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2B43NpGPe8HJUNuQfGGICZ6nqPGMvpGxWxMxfbT4EuU=;
	b=gkXi7RRGNNG0dWP9XCyccb1TbvpByJjEqheBpq/7TZjHcqQL7Ca/hmtMWlSgnz7qQj47wy
	GRPwS3xI2llUmxY6Ev/ZZFvDvYKGS4I5w6MFxi6Xhm4QWVJRcKstxgnap+YlgHSDMr30d2
	VGt0hemKhWn7B35oKyS/sh5Gji109HHadPyH6ryisDUZTTr6NPv4/7S1TWAqp2jJ90WUPC
	iiET1qxJHLt36XnPNvUzmRHUTdeNXzEys8Pu1xA2u/tE31Wrx3+eBbL/GHyy67F8JjrdEU
	b++UVa5wu5vKbOsnzF7LvJG3wUCqCQVetLVjpmfDvWPQwDdezw3qzWpQpeTe1A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126388; a=rsa-sha256;
	cv=none;
	b=MCLegCHSoxAVhosNkM44LK/s0faejb9clupB6pet4WOgYqmImKbING1UOX17dvsP/P3636
	PCrjB1cJ4rrNIilcJAtVef+L1Nu6FaVHRYAjgRgt4003UD3GqP9+P+V0PxnknvVz33mB2D
	iIS3lIndTfFhPwP3pgWJUJC6QVP/QNDWvpHTog2Rz0ID02M/jupi2lftPD+kCAQpivC12x
	aupCU0v76Io7M5FncH8RcP4nXB/UoRMGL27yZ8A/aSzwc481PKbqRXhnpsYU7Sm5jJ4Mxw
	VFEn3FhwQQTLS3TpngW8ydwDVikPD6H689WkN2mrlRwZVby7y3O7NXJxyY4KBA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 337863808B5; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH net-next v2 0/7] net: dsa: microchip: let the bridge decide
 about link-local frames
Date: Tue, 01 Dec 2026 12:59:43 +0100
Message-Id: <20261201-ksz-stp-link-local-v2-0-5dd1201d67c6@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIALC2DmsC/22OwQ6CMBBEf8Xs2VVaQg2e/A/DoZYFNuBC2kpQw
 78LRG8eJzPzZt4QyDMFOO/e4GnkwL0sQu934BorNSGXiwadaKOUzrANLwxxwI6lxa53tsPMZWm
 aG+dyk8BSHDxVPG3QKwhFFJoiFItzs4Hw5q24ZoWWdqQ7/hLHu2VZ+w2H2Pvn9mlUG+U7b/7Nj
 woTTHNLpcoqo0/qMpDUj+h74elQEhTzPH8AUtmDCOkAAAA=
X-Change-ID: 20261125-ksz-stp-link-local-5c53396cc960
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

On networks of KSZ9893-based devices, we saw frames take unexpected
paths and suspected a loop. With STP off, the KSZ bridges could not
help to find it: unlike a software bridge, they did not relay BPDUs,
so other bridges could not detect a loop through them. With STP on, we
hit other problems, fixed in net-next by the series merged in
6e0542a18a75 ("Merge branch
'net-dsa-make-a-shorter-bridge-ageing-time-take-effect'").

A Linux bridge with STP off relays BPDUs between its ports (commit
a598f6aebea2 ("bridge: relay bridge multicast pkgs if !STP")), and so do
bridges on mv88e6xxx and b53 switches. On the KSZ9477 family and
LAN937x, the switch traps BPDUs to the CPU, and the tagger marks them as
forwarded in hardware, so the bridge never sends them to the other ports
of the switch.

This series leaves trapped link-local frames unmarked, with a new DSA
helper. As a side effect, group_fwd_mask now also works for most other
trapped groups. The other patches handle what follows from that. FDB and
MDB entries for these groups would bypass the trap, so the driver
refuses them. The bridge now sends such frames back through the CPU
port, so the CPU port no longer learns addresses. That makes an old FDB
bug easy to hit; without the series it is hard to hit, so its fix comes
with the series to net-next.

The ksz8.c switches keep their behaviour. On the KSZ88x3 and KSZ8463
the static MAC table has only 8 entries, and of the ksz8.c switches I
can test only a KSZ8873.

To reproduce on a KSZ9893, with link partners on lan1 and lan2:

  ip link add br0 type bridge    # STP off by default
  ip link set lan1 master br0 up; ip link set lan2 master br0 up
  ip link set br0 up
  # Send BPDUs (01:80:C2:00:00:00) into lan1. Without the series none
  # reach lan2; with it, all do.

Tested on a KSZ9893.

Changes in v2:
- Link to v1: https://lore.kernel.org/r/20261126-ksz-stp-link-local-v1-0-39aed15f6271@pengutronix.de

---
Oleksij Rempel (7):
      net: dsa: add dsa_link_local_offload_fwd_mark()
      net: dsa: tag_mxl862xx: use dsa_link_local_offload_fwd_mark()
      net: dsa: tag_ksz: do not mark trapped link-local frames as forwarded
      net: dsa: microchip: ksz9477: do not keep the learned port in FDB entries
      net: dsa: microchip: ksz9477: do not learn addresses on the CPU port
      net: dsa: microchip: ksz9477: refuse FDB/MDB entries for trapped groups
      net: dsa: microchip: ksz9477: report the trapped link-local groups

 drivers/net/dsa/microchip/ksz9477.c      | 103 ++++++++++++++++++++++++++++---
 drivers/net/dsa/microchip/ksz_common.c   |   9 +++
 drivers/net/dsa/microchip/ksz_common.h   |  10 +++
 drivers/net/dsa/microchip/lan937x_main.c |  10 +--
 include/linux/dsa/ksz_common.h           |   5 ++
 net/dsa/tag.h                            |  25 ++++++++
 net/dsa/tag_ksz.c                        |  25 +++++++-
 net/dsa/tag_mxl862xx.c                   |   3 +-
 8 files changed, 169 insertions(+), 21 deletions(-)
---
base-commit: d7f7fac1c3220a430559c6d43904e27917ae1eb0
change-id: 20261125-ksz-stp-link-local-5c53396cc960

Best regards,
-- 
Oleksij Rempel <o.rempel@pengutronix.de>

