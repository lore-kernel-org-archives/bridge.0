Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479496;
	b=bSJ9FrI3BStScBK/T+hlE/4fHwoSjM3qtN/Om6bklcxTm+EqOpG97OQOrP57Pqj5w/yu
	 ooPD0ZrzdQKuCv3rsbbGq+MikQGdb20PlhkUIJRQ8pk1yS+qJ21YsBju492/JfHPFy3aX
	 3hWiYGwIYkKh5Eci6r5UtvRc3DN8QHSeyFXRI/P/bzUQ/ZCGvn0cdOpMB6uCZNa9bLaim
	 MoJCjSQVd8tIvLkePAL8RgpZVvoVwVrLSP1PjCCVl+YuqPeCaNu2GQgyGuj2eR34TUkvp
	 bKDQR53yBRf2MeWQ+t2AZPDKQbFMBhwbWAEWgT3AN7PfNm2MBa8MQOrq6+gUa4jwFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
	b=UEAG5Fs7sSJuvGC+tL+1LyNNtxacScaQEUozsgO3WVyGarRVa5DOLfiNfoUyiRSK8Y4K
	 YFii4vw/Pv/Gza1PXWRsmlDuBq3botxewZNRhh0lruy5pR4NwbVG26tDGbdyKVZvsB/Eo
	 L8SlIdKqoOGJZ5A1LDt32vDIRf0cIxTnY6Zf/se3W8pJDWbnMCi4a7ynA9UvewQFIIG0w
	 caos3uE//Vexsuh+hY/2Q9/utc52BptudJN36lUWj+Vg5E1LDbvUwJu/HK+BgDRfKroHT
	 ZSe/ftJ2fAPxUvzSJSbcpNHxA8eQVlgzF+7JioG78UxIMu47vzU/6mIEcn5rGc5ysDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iVe63A4f;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09E5606A31F
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iVe63A4f
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso6406426a12.2
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 09:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479494; x=1799084294; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
        b=iVe63A4fqehuM/8pvDAi408yOl0A9MWUPazql+7/4jRuOwLCiOL9j+QfYeqwkkOVhi
         qQuaHBfTvxts5Cp5hRQBOWP7uZgel9RLeNpIr4sk+iPIsBtGZgf3C4fIY8Tt+AZM9lNS
         XOs13Pob1cUiRGRqIVSnUNYlbCqN1GWFiOQsAenqE4h4HLarX+ktb9ef/8K0hgSty+tU
         EnQaiLGDEkFTGNlgYaxTCP5ilBfUfB4Bdx6SDMhIaLEVcC+b02Ama3evULXHPlGx31Ve
         fh8VAFEjlut5Yh1Ow3nTTekqskbOFKJjnc+WVyHvOfVPNKrBBn6Qmt1H2iT0394/kGMX
         fj4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479494; x=1799084294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
        b=YtIhBzpVBFgwAwOjwypAyqGFPJCfwt/u0B/CRosBPeBUa7DEtUHj8MNdNWo/FxhYPX
         kDMCOLbYjreA9O+9jQz+cpgFaE6+VTB8Szv42ONq7h6reBcZp8rHjgtv6YxB4p2Wx5hi
         9nXCzQU4Nno/ALnTWfvaRT4HDEhAbwJZGDw9VmC3xAnbtOMAWUfnIHCMa0MsGhDTQwKe
         l6s4yedyQ2kzNHHYpwCdPfeNaqLA0rzUAn6meHS1YMT45rVpXdfQhlwB86l1pYTE/5iX
         QKsDF8/YJ7YKYmeArLMcyPk2yATT63tFsPVRMoe9EcnoYPkJ95MH6VZKPIDRcdAAD6ip
         Xqog==
X-Forwarded-Encrypted: i=1; AL+hErHOvhJ6pPDV/8dUQLlAOphfFA78BEpunp09HSqoHTIi6PGWSa8pD6fxj2CQkHMn09kGFzjJKl8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFR39XpZebBhQ/hfQKvcHjDXTbVd1Dn57I2tNHXDH/H9zAPqnpk
	il6b88oegGN18r7BpHEu8ccjwDONJA40d76m9/PptGhNbrhMUbj94HnhUIK+97z+YA==
X-Gm-Gg: AZFdTZdHMovSHrGv3TeRpmrFhSiISF+wphkSavM/rI4qhDntu47I9brvrJKGqSHncJm
	KFEisni+TataCE5Qu4HoKO+d/Kifsnf9A1H8Z2VuDC5tpwqkPpCbNeFaXSMQOrKz/aSEtQoz/lI
	fJLIZCdvDCcDuNHDHWEVncTsJFEZ2+oIhf/R3Z5of4GBFdlINOJeqRNTHVKWz4vLY9xEtXHRPH0
	XztEKXlDhrwTm4uR9NmALrXZrAwqQIVcGt/4yPZq5QZXKkpN036cNw1/Yj5pt8bRtPOTV8pdxcn
	Qbpixvoi2X2RPhKqqV9R0O8fq7nWT+3o1ASLWONNvj5cXxig9906COfYpYqY8beiq17AxfkkSgT
	tJFD+0SRG2+wHk1EHl28bIz62nfs0fW9aKSAj8n7R3hDExRPPkiCWO4jxu7nUXVs/I5sj3hFjni
	xGBRYyCrI2sc/Q0KouhhWvyG+mgKTqQwQyK4Qyh8ExkmleyWQzuePCXsRRmaxt/8SnJbq2e2jG+
	gtMU6vDS+gwaodyGdxC4xDR1iB6yc6Y1bOUMExuQu9EPSEJhImhvklUSK267OeiCZe95uJJnUFb
	ed6DBNx3H9WsiJ5oJeYPZnFnzvJiZq7GfI/kYih9FN659nXUIIndVQd1ddlsTTolSm3/qjWXJ1/
	Qo31YzZR9bBDGgj2ZTYtS5I8yPXPgNQTRCZd6W89Ty4TZomubWta6sIDM+RkHEE3q7OJCLDV5mb
	f90ZuBGVhj89MykyTCohM0PDhVDRgOWsq1Rsp5nWKGnYo+E3yf8ZcRHZOfvFQNszSUhNEL8kg7v
	T8V5JEYD62S1E41Y2vwn4uuxzsVy8ywfBfMz0vDoxXtERBVpkrtsqodvs7uLPC8XOLl41BOKRJR
	Mg2g/hdpxE6oZpgUD8daKvyL5eAxCbvMumxbgBzUNaPEMh9ofnJTOyRKKpE+yQ==
X-Received: by 2002:a05:6402:c550:b0:6d6:38e:ba62 with SMTP id 4fb4d7f45d1cf-6d6038ebf39mr4603379a12.43.1798479493603;
        Mon, 28 Dec 2026 09:38:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm6492147a12.7.2026.12.28.09.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:38:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH nf v4 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Mon, 28 Dec 2026 18:38:09 +0100
Message-ID: <20261228173811.3078484-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

On a router with its LAN address on a VLAN device of a VLAN-filtering
bridge over switch ports, TCP connections stall once the software
flowtable takes them, because the replies leave the port with a VLAN tag.
OpenWrt issue 27001 shows it on a D-Link DGS-1210-10P.

Patch 1 leaves the untagged PVID of a bridge port out of the flow and
ignores its tag in the lookup. It adds a bridge helper for that. Other
VLANs that a port sends untagged and some stacked VLANs, on software ports
as well, are no longer offloaded: frames of another VLAN matched their
flows. Patch 2 adds the cases to nft_flowtable.sh, with a software bridge.

Tested in QEMU with KASAN and lockdep:
- dsa_loop, changed to use the mtk tag, with a model of the switch that
  delivers frames of the PVID untagged, or tagged with DSA removing the
  tag, or tagged with DSA keeping it. Without patch 1 the replies leave
  the port tagged in all three. With it both directions are offloaded and
  the replies leave untagged.
- nft_flowtable.sh: without patch 1, the checks for five of the six new
  cases fail, IPv4 and IPv6. With it, all checks pass, three runs with the
  bridge built in and three with bridge and flowtable as modules.

The check in the lookup takes about 36 ns for a frame with the tag of the
PVID and 30 ns with another tag, in a KVM guest without KASAN; untagged
frames skip it. struct flow_offload stays at 296 bytes; the two removed
fields were bits.

I used Claude (Anthropic) to help write these patches.

Changes in v4 (the first five from Sashiko's review of v3):
- 1/2: keep the tag of the PVID in the lookup if another VLAN tag follows.
  With an 802.1ad bridge, such a frame matched the flow of a VLAN device
  on the port.
- 1/2: one bridge helper instead of several calls and a hash lookup per
  packet.
- 1/2: do not offload a VLAN on top of the untagged PVID if a frame with
  only the inner tag is in another VLAN.
- 1/2: read the PVID and its untagged flag consistently while they change.
- 1/2: a bridge port that is a VLAN device itself: compare the port with
  the lower device of the VLAN device, not with its real device.
- 1/2: with the address on the bridge itself, offload only if the PVID of
  the bridge is also the untagged PVID of the port. This replaces 3/4.
- 2/2: new cases for a VLAN on top of the untagged PVID and for the address
  on the bridge, which replace 4/4; ns1 uses VLAN devices and static
  neighbours.
- Rebased onto nf, commit messages rewritten.
- v3: https://lore.kernel.org/netfilter-devel/20261219113041.2591059-1-julius@bairaktaris.de/

Changes in v3:
- 1/4: keep the tag in the lookup when a VLAN device on the port receives
  the frame; depend on BRIDGE || !BRIDGE_VLAN_FILTERING; remove
  ingress_vlans and in_vlan_ingress.
- 2/4: new case with the address on a VLAN device of the port.
- v2: https://lore.kernel.org/netfilter-devel/20261206230517.631458-1-julius@bairaktaris.de/

Changes in v2:
- Patches 3 and 4 (new): the PVID check for DEV_PATH_BR_VLAN_KEEP.
- v1: https://lore.kernel.org/netfilter-devel/20261205211954.22155-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port

 include/linux/if_bridge.h                     |   8 ++
 include/net/netfilter/nf_flow_table.h         |  17 ++-
 net/bridge/br_vlan.c                          |  49 ++++++-
 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_core.c            |   2 -
 net/netfilter/nf_flow_table_ip.c              |  28 +++-
 net/netfilter/nf_flow_table_offload.c         |  10 +-
 net/netfilter/nf_flow_table_path.c            |  46 ++++--
 .../selftests/net/netfilter/nft_flowtable.sh  | 136 ++++++++++++++++++
 9 files changed, 266 insertions(+), 31 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

