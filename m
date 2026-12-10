Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864910;
	b=UUlP2xdccxkUe/3U2ifXozIE49WgRbiCrLRLZ77X44k7FrujwDp2fp0w6T3Whmy9kGvi
	 iOsnS/8ti+65TuZBU6F9zV3nWwK0JaPEawodSakvFVY6mU+Hd6F8DVsuliFWISZBzRWRf
	 XJ1BIhC516zl9y6CRs1gXu94OIfqM2yeKmKII2qG9vo0Vg0YjrcZRxXcBcMep9Yopbu+i
	 zU5tTlzg0S7aNaP2SIRKDwG4AFt/nzF/ar7XIbJi5J1vdYWGH/yGVvWYxnydZsKlg34Sz
	 XZ+4mV3kqZ+rAvG9loZRqaSlrNkpt9vPDJkRVZ99oj2VYt0DPbJ3wA+MG5AV2hKlGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EEldXq3F/ymLmCIy5lzpxd8ZElvZpL6NFNgrQWB1xzU=;
	b=YlZC6focsNH+MD+P5767+lkDFfzVCscsMn1g1e9kNVMJN8FVBwbs1Fa8VnbGfqy9C8mT
	 +osFanDqK9vv03LGz1YCTaCSlZmTXrF8rwSrvV7ItiwPhVXPib3v+S3LpYg+GK8fRfc7P
	 m4AEr0Xm1phjRf+iFhgzNfxAPB6XPmVm+18GpANPshHT3bJ2c39htkMo+SP/DDu3i+Oc1
	 SxzsiglQMUdkjpK6LFr/IeNYBTafh8L18uCz7u3rRA4mrRXmt4D1mqptAStnSKMRm2NmB
	 zYUSGQkhPilr18EF02+aiBreVUmMQisforJOxSCFoE5+RNR/BQUthK5Yo+BE9sL1mkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyb5c93y;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8289606A31A
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 01:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8289606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyb5c93y
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so2703169eec.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 17:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864909; x=1797469709; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EEldXq3F/ymLmCIy5lzpxd8ZElvZpL6NFNgrQWB1xzU=;
        b=fyb5c93y2ird8VAa10ndOLbMJ6CmlsLN5vwVB37GSjtfcqmIyBhUvJIMy69XJcf6b4
         Hjltj1IC66meMV/dFxXlCs9hn8Z50tRT2iBxcxpGI+UmIm7dnhTlxB5OqJHYd7k2GEYJ
         JT1PoXdTWN5RjEoqRCnO+Q9SV0CzUqkK6B/zxrgfN8eL8mHvRbmQs9n29qZsMhw+xzjT
         H+Qfpxo+V/R+qAmS2yHMzQzwjVvipHyUVxfZvxWUyg3aecYQWOcD43eDzux0+adxtL/w
         jWCveFVKBgPhWDOhIKRrrOo/qziQX2rbyVesk4UFMwXLJJwYElcSPRVP+BtzkWp1u+rA
         61Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864909; x=1797469709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EEldXq3F/ymLmCIy5lzpxd8ZElvZpL6NFNgrQWB1xzU=;
        b=sr4bnCwl3z6fRsJvs3i7JeGGElBG1yxozF3l3CHghOSTCdT5pnVeuC061mKtbWHYL+
         HjFc1orD0x+wf7GW22GotvvdAQQ0OmqWL1CAmY0tBXd+W1UZJZl3QxDBkjZRkBFp8l6j
         Uysm9aiqGbxznMjNQCI32+P2wQKyiIlzBXuuyt9V1EVF2JdOoe9mnVgl/IlIrbhLN90y
         XcWd2oL1MqRqM0NDs3I3HOPmDjEw+OxcuJy8+B4+iMteq1PEIyB0Tk9fiUVPXXW6CiVh
         18fLbcuDVYN58ScX7CVfAgTM9L1XWk4p6AcRBsavKliknQBJVZ34SobUDlYcuLSqIj6v
         9peg==
X-Forwarded-Encrypted: i=1; AL+hErHlTSLhzkfXfoHq2BbvSAdb50Bq3D3B2yo2VpPaVlm/np+CBP9sP4sclytleQpN2ZrWqqojSy0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGQEBxYHQ3haGCkUVW4JerNKoPwv0XRS4Z29SDvkjksVJ+xS9v/
	Y6fn+KfHy55K5ngMa9QwpR+09SU23KtxQCUREp0AG/pNsUeXmsnjk8yE
X-Gm-Gg: AZFdTZcWNX+k8pRz3x1gBdVFpMO/QrVh9bxSX9usz1ONKzV9DHfAkiDNmeVZ/b2i3+B
	GWyslSUC8a7xriHLZ/GvG+BKoBLl4joj25XoCragmzAs+4bSf8wFir03//GG+qszsh3SexmKY2o
	U6NlEfOkhUU95547RFCzhSMOF5yIzkJ3GkB50+5LUttmZiYl3ZBztmUT0r1sRXIHtr9rTgWdICz
	WFJijKrHoCsPFbPKHW0hO1UJaEenDfqkxsi2D9hkRRoGS0eqcNggvZ5HJYxQOIP4gzfhDDflD2O
	RJO7Ec5xxKBzvX1BxaKwTT5Wwt2ge9zF2rTkzKxSjWmv/IDRVeFngeGDd58ejOMB7zpy0xf1ubb
	1ODQZMW7cXfJE9Wjl78TM2GS6Ex1cKsmBA8qXWnDmAeokFE4nNh+OD7ZfP1W5jGFnJAFZSyx2fR
	xSiX+X48tMtVtId5rdSJrVhcFMutvsCrrtHjLuoezizR7nPOflPefVv3IPTdWd8uEA/R5W6+PlI
	vRoon0KDpwbkRuq0Gh67E3HeCJdvH02UtuClpekpubluBpsPLplAzZeLQJ92WkEXvh0HKGAZSfo
	IQapBXPz37cw0zbXmmMfeypZjwMWR2qKZvEJSUi/ASaru0fjVfFogo/wH0vzJV/742EPbbPxikn
	GoA==
X-Received: by 2002:a05:7300:f80f:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-389bc3795fbmr4201658eec.28.1796864908922;
        Wed, 09 Dec 2026 17:08:28 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm13693822eec.7.2026.12.09.17.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:08:28 -0800 (PST)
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
Subject: [PATCH net v4 2/4] net: mscc: ocelot: fix the error check of the bridged LAG join
Date: Wed,  9 Dec 2026 17:08:13 -0800
Message-ID: <20261210010815.1596371-3-koralilgun@gmail.com>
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

ocelot_netdevice_changeupper() returns a notifier value, but
ocelot_netdevice_lag_changeupper() tests that value as an errno and
converts it with notifier_from_errno() a second time.

When an offloaded LAG of ocelot ports joins or leaves a bridge, the
first lower port returns NOTIFY_OK, the test is true and the loop ends.
So only the first port of the LAG runs ocelot_netdevice_bridge_join()
or ocelot_netdevice_bridge_leave(). The returned value also has
NOTIFY_STOP_MASK set, so the notifiers after ocelot do not see the
CHANGEUPPER event of the LAG.

When the join fails, the second conversion turns the error into a value
that notifier_to_errno() reads as 0. For -EBUSY from
switchdev_bridge_port_offload() when all hwdoms of the bridge are busy,
the value is 0xfffffff0, and __netdev_upper_dev_link() keeps the LAG in
the bridge without the offload. With the bridge patch of this series
that counts an offload only after its hwdom is set, a later leave of a
port from that LAG then hits WARN_ON(!p->offload_count) in
nbp_switchdev_del().

The early end of the loop also unbalances the offload count, with no
error needed. When a LAG of two or more ocelot ports joins a bridge,
only the first port offloads the LAG, so the bridge counts one offload.
Each port that later leaves the LAG unoffloads the LAG from
ocelot_netdevice_pre_lag_leave(). The first leave brings the offload
count of the LAG to 0 while the other port stays in it, and the second
leave hits WARN_ON(!p->offload_count) in nbp_switchdev_del().

Convert the result with notifier_to_errno() before the test, and return
the notifier value unchanged on an error. An error on a later port still
returns without an undo for the ports that already joined, as before the
commit in the Fixes tag. br_add_if() then frees the bridge port of the
LAG with the offload of the first port, and the first port keeps its
bridge state in ocelot. The -EBUSY of a full hwdom table can come only
from the first port, because the later ports find the offload count of
the LAG already set.

The Sashiko AI review of v3 of this series found the double conversion
of the error. Claude Code found the end of the loop on success and its
effect on the offload count in a read of the source. All effects above
come from a read of the source; no ocelot hardware was available, so
the patch is only compile-tested.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change and this changelog under my direction; a separate model
instance reviewed the patch. I reviewed the result.

Fixes: 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in ocelot_netdevice_event")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 4d45e136f08f..bf4175469831 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1563,8 +1563,8 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 			return NOTIFY_OK;
 
 		err = ocelot_netdevice_changeupper(lower, dev, info);
-		if (err)
-			return notifier_from_errno(err);
+		if (notifier_to_errno(err))
+			return err;
 	}
 
 	return NOTIFY_DONE;
-- 
2.43.0

