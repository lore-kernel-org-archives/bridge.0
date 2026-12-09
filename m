Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848465;
	b=HcICOFJXJodeu3my6KFR3IJkTKQPgm7i8/ifcgVwd0/fhuw17o78YIk4cmcmsgQOREn5
	 MUxc+dAIDGqK43Z24uUtUtSlu3crpf5kEmAG7TfmlAAbkm8Qyz+YYaIsF2V7lDTTepn/D
	 uHYiNNBZQTIGXWZMAFlrkA+vxCQ7B2qv7JHATyKKkQ+BHb2X73f63qszLZ3cDn95wGzRK
	 ytBrlpK0pxm/pfls++Key5mYpBFRUM9txGHqTGF8pgrwHBK/VfY/4NC8xnxs2lZb/Iq4M
	 Mju5EFjzQc5bXeToeSIL/Noy4S8aD9YuPL+b/pO+s0OKi7Dsgma0zFfssEt400BV7pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=zSWwT3yYgHlaRPRYOgaHKoFf/pC1R//C/CVdLlUcihc=;
	b=0m73htvahyoBWKklf767P5LeVcaV/o41S2umO9cljR4hTy/9sI3roxb076xuuz/KhCNt
	 /g5xxVsgpEFfOkKmCvirM/vOSf99qoA6f6mrjm2TwNqhke9hR/ZSYc3uX8+SDUfvuoR8d
	 QlRO6hVPhoDojBIKAVcjt4NtjRMmRMi1XKyZj4xaoQyTt04HHZ4fwPFMyrvWGVljtt1KZ
	 GHhlGdy53+HSEyxD3uJVkrLSo19rOfjVfbYGa0ttFPDrP9Zc4upl7RCEgF9F6oY59Yow5
	 i/0MCjzL6SmyCQ8FT2iwmDWf4are/Vsi828agDl2OAD9sqlNDRlY/s60BPbwghss1Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="B0/R9L/v";
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320D4606A32E
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 20:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320D4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B0/R9L/v
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-3282db206d3so20910eec.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848464; x=1797453264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zSWwT3yYgHlaRPRYOgaHKoFf/pC1R//C/CVdLlUcihc=;
        b=hRUBWnjgw7hUBsblrLEWzZ/ehyyPodpN4iLqez5rpaQ9lSaHdhougqYfFa6zzJMZXI
         injx2aEN6ullpptgid/dX9qoaXHgd++yJ19cAF5bI1Jm8IN4bg1kVpV1qJd2K9nuWmJ8
         iHx9lBFJEv9Ovgw18UppHy/2izpKDatOX74BHTKokhzLsCjaDifUErqcJ5qKe4ZE5z43
         EvKEPfkPc674Yv/Y5ZXua7alm0rUyDe8cgFxdaTxx1j52YAM0h6anof+RzHBaNWExxBr
         PyuQY/CIdMaBq+MDuLsl4vk/zjWtcMuQtMapl3jcEvKFm0PKF2EzsdhuoARjXNFE31+F
         svfg==
X-Forwarded-Encrypted: i=1; AL+hErH3xoec97ewASeGCuZ0E1TYSfR4EHqG89IpMGT04vKdN63FetRT+sU/CItsotZfRCRiKAQmCGo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFKs6ZceU7Vz0g7WlM9mWdYdHvQjvhg1isOzLV/I51jQi+UXMYU
	y7C+O1iln09I+bLP3l5iBbJbBEJ0XHg0pQ5sMSZHlXAsdnieE+1QQImcojApo8WKhCTJTGUwaLy
	czsm4l8sZetpR8CopZoIORiOb+65USty7iLk75lAdulF/IzF9sCCaLgFsPM4Dgt4oIiS2J9ek80
	L0huEgYxDaMwcxhyPRuimSMUAEDQJrfdMjeQjwmj0jl1sVDhQayZiBcGqpRFDmE1t9sazc+PiPS
	mBl3GmJJWSmDEga
X-Gm-Gg: AZFdTZfY58NN0GuHivCkKCpMWcBeYDFaryZ0mgn5pkEE+19r27iQtPFYYNzrhoYdMNN
	8m1KkjquefbPG3wAFktAqvbfTp/PG08/b4VAXsU0wbvRtsCfFJ6RGC+e7B1fe5dXAOam0W8eKYN
	zi/a9h0TcXo8sxyBta+usk5cite2orty4s2GGWnW5hXaEl6Co9H8KCJBA6soNU2rOHhN6PpSUsP
	KnLf17dQrWtZaALPoJDi6TzFZL35fxi4AX9c0dzRG+5bmvmk7wVeUvpgbL16KGSmmIlDgWeDSZk
	j5ldOKuEYWrSapfmbAl8K7/KPadkqbn2co7Ltb62LvLDFWY15mW/1VR8HL6PBysaTasBiOyu4Mn
	JRWBLlhKIt+JsJIFQM0yTmI9civApHG1M14hBH0yAmtZUb66QtCg5/3oQM8f7lKR0qsp7f0ngAu
	W7hObMKAK+LXmg49aMrSptSnNfQk36fMG+JK8spMm0
X-Received: by 2002:a05:7300:7304:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389bc346694mr5061580eec.19.1796848463823;
        Wed, 09 Dec 2026 12:34:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389bee43f7fsm547428eec.4.2026.12.09.12.34.23
        for <bridge@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:34:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923b3f67766so18926966d6.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848462; x=1797453262; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zSWwT3yYgHlaRPRYOgaHKoFf/pC1R//C/CVdLlUcihc=;
        b=B0/R9L/vTHGEawtVOAE30P87qb3cKSv6v03zdRRDN5aO6as/92NQ9ssfPSWIGBA80r
         B6WSvy7XA2T2PEL3fiVoR29VHRLj0aA8WtBVtOM1tmLsVXOWtP5jCQ7A+V6oLb1l2FA0
         8tHVcw9TMnD0ZrojJrG0SoNDzDtw7PXNe4Q7s=
X-Forwarded-Encrypted: i=1; AL+hErGciGrSK3qwWZsaNMyEYqNhqMRkVvONFwS+nhblv6bvUbFqpOPxe2ZruQTU/M0jEjf9nN6YUFQ=@lists.linux.dev
X-Received: by 2002:a05:622a:259a:b0:549:df10:f62a with SMTP id d75a77b69052e-55e7da6dac9mr59492251cf.73.1796848462197;
        Wed, 09 Dec 2026 12:34:22 -0800 (PST)
X-Received: by 2002:a05:622a:259a:b0:549:df10:f62a with SMTP id d75a77b69052e-55e7da6dac9mr59491481cf.73.1796848461503;
        Wed, 09 Dec 2026 12:34:21 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	bridge@lists.linux.dev,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	razor@blackwall.org,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 0/8] Add Northstar FA TCP/UDP NAT offload with per-flow bridge validation
Date: Wed,  9 Dec 2026 12:34:03 -0800
Message-ID: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Add nftables flowtable offload for the original flow accelerator in
BCM4708/BCM5301X. The eight patches provide bindings, B53/DSA metadata
and exception paths, cached-owner validation, per-flow bridge cache
revalidation, an RCU-safe STP accessor, the bgmac backend, KUnit tests
and a qualification guide.

Support a standalone WAN opposite an untagged LAN bridge with wired
ports and software members such as a PCIe WLAN device. Wired IPv4 TCP
and UDP SNAT/DNAT can use FA; software members keep software forwarding.
Two standalone DSA router ports remain supported. Require distinct
LAN/WAN router MACs, MTU 1500 and one hardware flowtable in the initial
network namespace. Include only physical wired DSA ports in that table.

GMAC2 and switch CPU port 8 (IMP0) carry the inline data path. GMAC0
and switch CPU port 5 (IMP1) carry TCP control, TTL, MTU and ingress
exceptions outside FA. Both protocols require the auxiliary connection.
Shared source-MAC guards force continued tuples arriving on another
physical port through Linux learning. Resource exhaustion preserves
software forwarding. Existing device trees must explicitly opt in.

Changes in v3:
  - Address Rob Herring's review with a complete BCMA GMAC schema,
    referencing common Ethernet and MDIO schemas and rejecting unknown
    properties. Remove the hard-coded unit-address constraint, use
    plain descriptions and add a complete GMAC example.
  - Address Nikolay Aleksandrov's bridge review by removing the global
    FDB netevent and namespace-wide generation. Bridge learning and
    FDB publication/deletion are unchanged; no static key is needed.
  - Reuse the cached bridge-path resolver during flowtable GC and
    admission. Retain validation-only routes for software bridge
    caches, including hardware-capacity fallback owners. An unrelated
    MAC or bridge no longer retires the connection. Add no packet-path
    FDB lookup. Preserve unsupported-path and non-bridge semantics.
  - Recover asynchronously through GC and queued hardware deletion.
    Full OFFLOAD-owner release can take another GC pass. Do not claim
    immediate convergence or zero transient loss during a client move.
  - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
    revalidation, and independent bridge STP accessor preparation.
  - Pair the accessor's READ_ONCE() with WRITE_ONCE() in br_set_state().
    Place the bridge preparation immediately before its new RCU caller.
  - Remove the driver's global FDB-event handler. Per-flow destruction
    retires NAT rows and shared source guards. Keep other topology and
    policy notifications.
  - Add focused GC/reference/ownership tests, update queued hardware
    admission tests and document the new convergence policy. Repeat
    targeted board qualification of the driver and flowtable code.

Changes in v2 (retained features):
  - Support the usual bridged-LAN router layout and software members,
    with shared source guards and ordinary LAN switching preserved.
  - Validate the owner's cached routes and neighbours without creating
    entries; obtain the authoritative reverse peer for ingress guards.
  - Strengthen TCP control, route-policy, next-hop, low-MTU, exception
    guard and notifier lifetime handling. Reject uncertain hardware.
  - Correct the register-window binding and auxiliary CPU-port naming,
    expand tests and document bridge and fallback qualification.
  - The v2 global FDB generation is superseded by the v3 GC approach.

v1: https://lore.kernel.org/all/20261116222519.1416501-1-florian.fainelli@broadcom.com/

Dependencies:
The base-commit and prerequisite-patch-id trailers identify the tested
net-next snapshot and the same five independent fixes supplied with v2:

  net: ethernet: bgmac: validate RX length against the DMA packet capacity
  netfilter: flowtable: do not forward frames not addressed to the host
  netfilter: flowtable: retain offload ownership until deletion completes
  net: dsa: tag_brcm: fix link-local detection with a prepended tag
  net: ethernet: bgmac: update netdev MTU after changing the MAC

Validation of v3:
  - December 9: binding meta-schema, YAML lint/style, both compiled
    examples and 193 validation cases pass. These include all 176
    GMAC nodes from 44 existing Northstar boards and eight malformed
    nodes rejected by the revised schema.
  - The driver and flowtable qualification below ran on December 2
    on BCM953012ER / BCM53012. The only source change since that run
    is the GMAC schema; runtime code, tests and board DTs are identical.
  - ARM W=1 built-in and full module link/modpost, plus targeted objects
    with FA disabled and BRIDGE=n. No new warnings in changed files;
    the full build retains warnings in unrelated existing code.
  - 38/38 combined QEMU KUnit cases. Intermediate generic-only and
    bridge-cache stages pass 3/3 and 6/6 standalone flowtable cases.
  - Classic, software-flowtable and hardware TCP/UDP SNAT/DNAT controls,
    with advancing FA direction counters, raw keys, payload integrity,
    correct checksums and one TTL decrement.
  - 160 unrelated FDB add/delete operations across software and hardware
    controls, both on the active bridge and another bridge. Existing
    owners remain cached; hardware direction counters keep advancing.
  - Continued-tuple movement from a software member to wired ingress
    and back. Measured full owner release was 903 ms in the software
    case and 1440 ms in the hardware-to-software case. Hardware rows
    and source guards retire without global FA invalidation; strict
    delivery checks pass after convergence.
  - Simultaneous wired hardware NAT and software-member NAT, plus
    wrong-ingress source-guard trapping. No payload failures or new
    runtime kernel/FA faults; the board remains untainted.
  - All eight feature patches pass checkpatch.pl --strict without
    suppressions. Mail replay reproduces each intermediate tree and
    the final source, whose only hardware-tested-tree delta is the binding.

A software bridge member was emulated with veth; no actual WLAN radio
was tested. A fresh 24-hour soak of the GC implementation has not run.
The completed v2 soak does not qualify this changed implementation.
BCM4708/BCM53011 hardware, every physical LAN port, FA2/FA+, PPPoE and
maximum throughput remain outside this validation. Register access
still depends on the bootloader's GMAC3 state as documented.

OpenAI Codex assistance covered implementation, tests, documentation,
lab orchestration, changelogs and this unsent submission draft, using
kernel sources, prior work and the supplied review feedback.

Florian Fainelli (8):
  dt-bindings: net: describe the Northstar flow accelerator
  net: dsa: add Broadcom FA metadata and IPv4 exception paths
  net: flow_offload: allow drivers to validate and invalidate cached
    paths
  netfilter: flowtable: revalidate cached bridge destinations during GC
  net: bridge: allow RCU readers of the port STP state
  net: bgmac: add Northstar IPv4 TCP/UDP NAT flowtable offload
  net: add KUnit coverage for FA and flowtable path validation
  docs: net: document Northstar FA setup and NAT qualification

 .../bindings/net/brcm,bcm4708-fa.yaml         |   52 +
 .../bindings/net/brcm,bcm5301x-gmac.yaml      |   55 +
 .../ethernet/broadcom/bcm-ns-fa.rst           |  648 +++++
 .../device_drivers/ethernet/index.rst         |    1 +
 MAINTAINERS                                   |    7 +
 drivers/net/dsa/b53/Kconfig                   |   12 +
 drivers/net/dsa/b53/b53_common.c              |  520 +++-
 drivers/net/dsa/b53/b53_fa_test.c             |  124 +
 drivers/net/dsa/b53/b53_priv.h                |   16 +
 drivers/net/dsa/b53/b53_regs.h                |   39 +
 drivers/net/ethernet/broadcom/.kunitconfig    |   24 +
 drivers/net/ethernet/broadcom/Kconfig         |   39 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcm-ns-fa-test.c    |  795 ++++++
 drivers/net/ethernet/broadcom/bcm-ns-fa.c     | 2209 +++++++++++++++++
 drivers/net/ethernet/broadcom/bcm-ns-fa.h     |   30 +
 drivers/net/ethernet/broadcom/bgmac-bcma.c    |    5 +
 drivers/net/ethernet/broadcom/bgmac.c         |   30 +
 drivers/net/ethernet/broadcom/bgmac.h         |    2 +
 include/linux/dsa/brcm.h                      |   34 +
 include/net/dsa.h                             |    2 +
 include/net/flow_offload.h                    |   14 +
 include/net/netfilter/nf_flow_table.h         |   11 +-
 net/bridge/br_stp.c                           |    9 +-
 net/dsa/Kconfig                               |   23 +
 net/dsa/tag_brcm.c                            |  166 +-
 net/dsa/tag_brcm_test.c                       |  200 ++
 net/netfilter/Kconfig                         |   15 +-
 net/netfilter/nf_flow_table_core.c            |   22 +-
 net/netfilter/nf_flow_table_core_test.c       |  274 ++
 net/netfilter/nf_flow_table_offload.c         |  174 ++
 net/netfilter/nf_flow_table_offload_test.c    |  243 ++
 net/netfilter/nf_flow_table_path.c            |    3 +
 net/netfilter/nft_flow_offload.c              |    6 +-
 34 files changed, 5771 insertions(+), 34 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 create mode 100644 Documentation/networking/device_drivers/ethernet/broadcom/bcm-ns-fa.rst
 create mode 100644 drivers/net/dsa/b53/b53_fa_test.c
 create mode 100644 drivers/net/ethernet/broadcom/.kunitconfig
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.c
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.h
 create mode 100644 net/dsa/tag_brcm_test.c
 create mode 100644 net/netfilter/nf_flow_table_offload_test.c


base-commit: d1f4b7c6b997c29de67ad7178ababac2328cb1b4
prerequisite-patch-id: cc5740b3c0df34f00a185bc49b48af0de0b4f246
prerequisite-patch-id: 4a2aa7a8f7a1670091364bf8856b1286bdd4e371
prerequisite-patch-id: 4dac987af9eb210ace8e99bf06ce4273995692bb
prerequisite-patch-id: d322079467996d4b88d7f928251d11869862b32a
prerequisite-patch-id: bfc2b85226ebd6baac17d44e5909873c908e821c
