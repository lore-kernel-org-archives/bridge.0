Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392336;
	b=AUnzhuHDew3uXxF+2KXWrLZARbGqPAdNE9rU+tpvR5hZ9bdMf5h01PsW4vU6zWZnw4y8
	 rNZlqcrIkSrhsj4yIev63/hliUzk3mIujOr6omu6zbboQt3+TjU0xXikV3oVC/NZ8h8U4
	 tqaTEMDpBCpbtLgRdQ99qgPybT2UcQ9h91LearC5QcSTEeAY/fZ6oZDNsJKg4YU2JlG5n
	 UX3phcBCnG56fKG9NWsw0vZonELrGFDxGzFuXqB5ZMeT1F6u1vlVKFEGtQ7wRz5JInGuP
	 oh+F+aOrW1V1D4N9p3cj16Ii6iM1c+AGa2DpjhPyiq3sp3gCD62QUITzmcCsLtRfcDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9OOJ8ioqXcNF5SDFg85ci+rcbl+3ri/RR2Ldmw3g5Sc=;
	b=D9YAy2cdNyP0yky+FsF63WPW/49Z1cLtOvugWRZH1odizN9rPYrV3dM1c+z0Nth0gCzf
	 IA07hOkxT24OOZRAzEswcxsMIrGJ1QDha821mY7Q0XgOYtgIkQRqgWYCoD+XQ9C72DEhf
	 HVF+0UdJEBvGqHmNcRB6K1WJLZbl4XTLdqEfcPB0SLYtd6AjGk1FkYvkM/wPcEdZS3qmb
	 jqaVdf0F0vk72j32ztDB8YICnBgRT4PQTOdG04u91bCb+VOM9uX3p2SL7eiHmZbPHBb80
	 WgqQM03bpRpI3Kt+90re2BOM1eBMoHTKS76h89aIIfdZMqj/PwylUJEnB7jCt0x8Alg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sh8Amhxa;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA16606A326
	for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 03:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA16606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sh8Amhxa
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so348149385a.3
        for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 19:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797392335; x=1797997135; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OOJ8ioqXcNF5SDFg85ci+rcbl+3ri/RR2Ldmw3g5Sc=;
        b=Sh8Amhxar8mM3JOeFeJtRAPFb4LUwGqPR76ygIqvSlqd0uKuGWgTyHxlyhTv4yMx4H
         wJ8SyjDFqATS3p10dh0K1cmOSNoj3TZOaar/5sp1PoPpvItAVJqOZPnq5IhOSipEBwFq
         Uruonx8NLlAUQyhsj3dHC5gi1CYlXponqwEC8GvwxDiKV0+EwyS9X/k87af1zh7hvX/i
         yuvkeI9lMyY8/yWuzQhRJU/w5bfdBW3P5VNs99EUxeIQeourcBM4oE31tpmj4O4wTclx
         lj+w3QszZa2Df74dRCLe40+aoUr1V9DlN75VyLa5ID460UpFiVlYu0LzWqrj2kaNqDqV
         QYSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392335; x=1797997135;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9OOJ8ioqXcNF5SDFg85ci+rcbl+3ri/RR2Ldmw3g5Sc=;
        b=EzvZgP2Pf32gTbnj4b1B/6VoaJbFgevwK4lyr6EwgkBt7yU09AelbmmHitVsthzWcI
         pfeTYDn4K7x7JBOXBGMpDyM9waMQHXxXhsk7laOqCIBPnj0lVwNdl3q3VNOBFnnGItvG
         zgj9FO59w5LSf83WQfLqRGSSuj07RmN1jWVPEdkr4rstjcmrQSI4xMnFWG2R5CbbU6UY
         JUYCJiAJZGV5KqwBBylFUIM6VEvtOoXO5sgH3YBhITfGLMqcfTirll2n2RKToyRs8cBe
         H6p4e1yQYLVG/HUjx1aR7sfb4ZtBktTzidG8ogi6jIr4R8fHGm1jHq5csMzIhGBpO/fn
         0I4w==
X-Forwarded-Encrypted: i=1; AL+hErHor6/XwqqSbprx6RlPPMWtK9n6CY2ZsOwFBLoxRFN9riQv9OvvpP8/74UCIVbCgjjqbKjVX1c=@lists.linux.dev
X-Gm-Message-State: AB4q+uEKluYG/Z14AktXT8O2qqKTEyO//z4f2904o7feEwEXa4artIdX
	ab1T6jTL309+BRbcyRbBykcvtSuX//6S9VC3368O9vDIsefjSmeaOo6e6p+usQy8DTe31/bjNyt
	FUvT1KqV1sw==
X-Received: from qvac23-n2.prod.google.com ([2002:a05:6214:8217:20b0:921:d66a:57a8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a70c:b0:94c:aa4b:f247
 with SMTP id af79cd13be357-94d49eebec5mr213997385a.81.1797392334498; Tue, 15
 Dec 2026 19:38:54 -0800 (PST)
Date: Tue, 15 Dec 2026 22:38:53 -0500
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
Message-ID: <willemb.36aab520ef9b7@google.com>
Subject: Re: [PATCH net-next v3 0/8] Add Northstar FA TCP/UDP NAT offload with
 per-flow bridge validation
From: Willem de Bruijn <willemb@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, andrew+netdev@lunn.ch, andrew@lunn.ch, 
	bcm-kernel-feedback-list@broadcom.com, bridge@lists.linux.dev, 
	conor+dt@kernel.org, corbet@lwn.net, coreteam@netfilter.org, 
	davem@davemloft.net, devicetree@vger.kernel.org, edumazet@kernel.org, 
	fw@strlen.de, horms@kernel.org, idosch@nvidia.com, jonas.gorski@gmail.com, 
	krzk+dt@kernel.org, kuba@kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	olteanv@gmail.com, pabeni@redhat.com, pablo@netfilter.org, phil@nwl.cc, 
	rafal@milecki.pl, razor@blackwall.org, rdunlap@infradead.org, robh@kernel.org, 
	skhan@linuxfoundation.org
Content-Type: text/plain; charset="utf-8"

Florian Fainelli wrote:
> Add nftables flowtable offload for the original flow accelerator in
> BCM4708/BCM5301X. The eight patches provide bindings, B53/DSA metadata
> and exception paths, cached-owner validation, per-flow bridge cache
> revalidation, an RCU-safe STP accessor, the bgmac backend, KUnit tests
> and a qualification guide.
> 
> Support a standalone WAN opposite an untagged LAN bridge with wired
> ports and software members such as a PCIe WLAN device. Wired IPv4 TCP
> and UDP SNAT/DNAT can use FA; software members keep software forwarding.
> Two standalone DSA router ports remain supported. Require distinct
> LAN/WAN router MACs, MTU 1500 and one hardware flowtable in the initial
> network namespace. Include only physical wired DSA ports in that table.
> 
> GMAC2 and switch CPU port 8 (IMP0) carry the inline data path. GMAC0
> and switch CPU port 5 (IMP1) carry TCP control, TTL, MTU and ingress
> exceptions outside FA. Both protocols require the auxiliary connection.
> Shared source-MAC guards force continued tuples arriving on another
> physical port through Linux learning. Resource exhaustion preserves
> software forwarding. Existing device trees must explicitly opt in.
> 
> Changes in v3:
>   - Address Rob Herring's review with a complete BCMA GMAC schema,
>     referencing common Ethernet and MDIO schemas and rejecting unknown
>     properties. Remove the hard-coded unit-address constraint, use
>     plain descriptions and add a complete GMAC example.
>   - Address Nikolay Aleksandrov's bridge review by removing the global
>     FDB netevent and namespace-wide generation. Bridge learning and
>     FDB publication/deletion are unchanged; no static key is needed.
>   - Reuse the cached bridge-path resolver during flowtable GC and
>     admission. Retain validation-only routes for software bridge
>     caches, including hardware-capacity fallback owners. An unrelated
>     MAC or bridge no longer retires the connection. Add no packet-path
>     FDB lookup. Preserve unsupported-path and non-bridge semantics.
>   - Recover asynchronously through GC and queued hardware deletion.
>     Full OFFLOAD-owner release can take another GC pass. Do not claim
>     immediate convergence or zero transient loss during a client move.
>   - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
>     revalidation, and independent bridge STP accessor preparation.
>   - Pair the accessor's READ_ONCE() with WRITE_ONCE() in br_set_state().
>     Place the bridge preparation immediately before its new RCU caller.
>   - Remove the driver's global FDB-event handler. Per-flow destruction
>     retires NAT rows and shared source guards. Keep other topology and
>     policy notifications.
>   - Add focused GC/reference/ownership tests, update queued hardware
>     admission tests and document the new convergence policy. Repeat
>     targeted board qualification of the driver and flowtable code.
> 
> Changes in v2 (retained features):
>   - Support the usual bridged-LAN router layout and software members,
>     with shared source guards and ordinary LAN switching preserved.
>   - Validate the owner's cached routes and neighbours without creating
>     entries; obtain the authoritative reverse peer for ingress guards.
>   - Strengthen TCP control, route-policy, next-hop, low-MTU, exception
>     guard and notifier lifetime handling. Reject uncertain hardware.
>   - Correct the register-window binding and auxiliary CPU-port naming,
>     expand tests and document bridge and fallback qualification.
>   - The v2 global FDB generation is superseded by the v3 GC approach.
> 
> v1: https://lore.kernel.org/all/20261116222519.1416501-1-florian.fainelli@broadcom.com/
> 
> Dependencies:
> The base-commit and prerequisite-patch-id trailers identify the tested
> net-next snapshot and the same five independent fixes supplied with v2:
> 
>   net: ethernet: bgmac: validate RX length against the DMA packet capacity
>   netfilter: flowtable: do not forward frames not addressed to the host
>   netfilter: flowtable: retain offload ownership until deletion completes
>   net: dsa: tag_brcm: fix link-local detection with a prepended tag
>   net: ethernet: bgmac: update netdev MTU after changing the MAC
> 
> Validation of v3:
>   - December 9: binding meta-schema, YAML lint/style, both compiled
>     examples and 193 validation cases pass. These include all 176
>     GMAC nodes from 44 existing Northstar boards and eight malformed
>     nodes rejected by the revised schema.
>   - The driver and flowtable qualification below ran on December 2
>     on BCM953012ER / BCM53012. The only source change since that run
>     is the GMAC schema; runtime code, tests and board DTs are identical.
>   - ARM W=1 built-in and full module link/modpost, plus targeted objects
>     with FA disabled and BRIDGE=n. No new warnings in changed files;
>     the full build retains warnings in unrelated existing code.
>   - 38/38 combined QEMU KUnit cases. Intermediate generic-only and
>     bridge-cache stages pass 3/3 and 6/6 standalone flowtable cases.
>   - Classic, software-flowtable and hardware TCP/UDP SNAT/DNAT controls,
>     with advancing FA direction counters, raw keys, payload integrity,
>     correct checksums and one TTL decrement.
>   - 160 unrelated FDB add/delete operations across software and hardware
>     controls, both on the active bridge and another bridge. Existing
>     owners remain cached; hardware direction counters keep advancing.
>   - Continued-tuple movement from a software member to wired ingress
>     and back. Measured full owner release was 903 ms in the software
>     case and 1440 ms in the hardware-to-software case. Hardware rows
>     and source guards retire without global FA invalidation; strict
>     delivery checks pass after convergence.
>   - Simultaneous wired hardware NAT and software-member NAT, plus
>     wrong-ingress source-guard trapping. No payload failures or new
>     runtime kernel/FA faults; the board remains untainted.
>   - All eight feature patches pass checkpatch.pl --strict without
>     suppressions. Mail replay reproduces each intermediate tree and
>     the final source, whose only hardware-tested-tree delta is the binding.
> 
> A software bridge member was emulated with veth; no actual WLAN radio
> was tested. A fresh 24-hour soak of the GC implementation has not run.
> The completed v2 soak does not qualify this changed implementation.
> BCM4708/BCM53011 hardware, every physical LAN port, FA2/FA+, PPPoE and
> maximum throughput remain outside this validation. Register access
> still depends on the bootloader's GMAC3 state as documented.
> 
> OpenAI Codex assistance covered implementation, tests, documentation,
> lab orchestration, changelogs and this unsent submission draft, using
> kernel sources, prior work and the supplied review feedback.
> 
> Florian Fainelli (8):
>   dt-bindings: net: describe the Northstar flow accelerator
>   net: dsa: add Broadcom FA metadata and IPv4 exception paths
>   net: flow_offload: allow drivers to validate and invalidate cached
>     paths
>   netfilter: flowtable: revalidate cached bridge destinations during GC
>   net: bridge: allow RCU readers of the port STP state
>   net: bgmac: add Northstar IPv4 TCP/UDP NAT flowtable offload
>   net: add KUnit coverage for FA and flowtable path validation
>   docs: net: document Northstar FA setup and NAT qualification
> 
>  .../bindings/net/brcm,bcm4708-fa.yaml         |   52 +
>  .../bindings/net/brcm,bcm5301x-gmac.yaml      |   55 +
>  .../ethernet/broadcom/bcm-ns-fa.rst           |  648 +++++
>  .../device_drivers/ethernet/index.rst         |    1 +
>  MAINTAINERS                                   |    7 +
>  drivers/net/dsa/b53/Kconfig                   |   12 +
>  drivers/net/dsa/b53/b53_common.c              |  520 +++-
>  drivers/net/dsa/b53/b53_fa_test.c             |  124 +
>  drivers/net/dsa/b53/b53_priv.h                |   16 +
>  drivers/net/dsa/b53/b53_regs.h                |   39 +
>  drivers/net/ethernet/broadcom/.kunitconfig    |   24 +
>  drivers/net/ethernet/broadcom/Kconfig         |   39 +
>  drivers/net/ethernet/broadcom/Makefile        |    1 +
>  .../net/ethernet/broadcom/bcm-ns-fa-test.c    |  795 ++++++
>  drivers/net/ethernet/broadcom/bcm-ns-fa.c     | 2209 +++++++++++++++++
>  drivers/net/ethernet/broadcom/bcm-ns-fa.h     |   30 +
>  drivers/net/ethernet/broadcom/bgmac-bcma.c    |    5 +
>  drivers/net/ethernet/broadcom/bgmac.c         |   30 +
>  drivers/net/ethernet/broadcom/bgmac.h         |    2 +
>  include/linux/dsa/brcm.h                      |   34 +
>  include/net/dsa.h                             |    2 +
>  include/net/flow_offload.h                    |   14 +
>  include/net/netfilter/nf_flow_table.h         |   11 +-
>  net/bridge/br_stp.c                           |    9 +-
>  net/dsa/Kconfig                               |   23 +
>  net/dsa/tag_brcm.c                            |  166 +-
>  net/dsa/tag_brcm_test.c                       |  200 ++
>  net/netfilter/Kconfig                         |   15 +-
>  net/netfilter/nf_flow_table_core.c            |   22 +-
>  net/netfilter/nf_flow_table_core_test.c       |  274 ++
>  net/netfilter/nf_flow_table_offload.c         |  174 ++
>  net/netfilter/nf_flow_table_offload_test.c    |  243 ++
>  net/netfilter/nf_flow_table_path.c            |    3 +
>  net/netfilter/nft_flow_offload.c              |    6 +-
>  34 files changed, 5771 insertions(+), 34 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
>  create mode 100644 Documentation/networking/device_drivers/ethernet/broadcom/bcm-ns-fa.rst
>  create mode 100644 drivers/net/dsa/b53/b53_fa_test.c
>  create mode 100644 drivers/net/ethernet/broadcom/.kunitconfig
>  create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
>  create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.c
>  create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.h
>  create mode 100644 net/dsa/tag_brcm_test.c
>  create mode 100644 net/netfilter/nf_flow_table_offload_test.c
> 
> 
> base-commit: d1f4b7c6b997c29de67ad7178ababac2328cb1b4
> prerequisite-patch-id: cc5740b3c0df34f00a185bc49b48af0de0b4f246
> prerequisite-patch-id: 4a2aa7a8f7a1670091364bf8856b1286bdd4e371
> prerequisite-patch-id: 4dac987af9eb210ace8e99bf06ce4273995692bb
> prerequisite-patch-id: d322079467996d4b88d7f928251d11869862b32a
> prerequisite-patch-id: bfc2b85226ebd6baac17d44e5909873c908e821c

This series fails to apply cleanly to net-next, so CI checks could not
run. Please rebase onto current net-next and repost v4

