Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693594;
	b=DQT2hActLExE7cgK2mNOVnwVSi2vE6iaNgNcWkD7+7TmAItHC2jFlySV3ciSs2A/pODC
	 e2kc1l64Fy1EOVFhMhx1y+IYc1F34DbsYNrirwIgaD9+vMgrMa4ykrB+78qOxKhd+SuXJ
	 YNwXKpBt/iLk16VB08yllFzEe9mmrOX/qWUlqpl61MVGRYQZGW1knu92eKNDAiM7oUzSL
	 mULOgcrom88nlTzPqVMiw2VTQNENokcSFyWjAgBSnYv2fAtWlh7ec0ufYMF2ZbtQbB/1M
	 e2TeNUqpVgJXpRWrTcpzYHs6w/dNYn9BO1fh20cuBvhuIWllKWSmVMu4+YME12bUCPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZvgWGE1heOI4tyUaaU/vO3tyTPVuuZNUgKYRylF8JVo=;
	b=MFqhOIAWSNUqXhZHsnWQK8xTQNnuuo98BeVd+dCVDKb0UMKywy+aMHPS0bt1AqniauDJ
	 IlUA72KPm6PN/5q279+SnhkhL0ccjLFAa/h8nL0Bt54I1xmRasKiGK682flbnRu/PPaM0
	 hZEDH8MWt+ZxwCWaX+RDuiGp5o0s68psR4xRW0K5ODmo4JuzvKHT4I14Pb2pIY2Qpyet+
	 hH4BxdUJ8krFDfj/ph48WJ8ptuqral4Bfb5X//evr36HZoq2UVwBS4V8BAsaA1iVI7crc
	 hs0E2qausBnTiMC4VcV5+qBJPaVCHSMAiV/t93Fn2otESGT9r+if2uTB/7YAnQTS4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="eKc/VY9w";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B659A606A332
	for <bridge@lists.linux.dev>; Sat, 19 Dec 2026 15:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B659A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eKc/VY9w
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a9009so55862216d6.3
        for <bridge@lists.linux.dev>; Sat, 19 Dec 2026 07:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797693593; x=1798298393; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvgWGE1heOI4tyUaaU/vO3tyTPVuuZNUgKYRylF8JVo=;
        b=eKc/VY9w8AcYOEb3UHfZCUfgiEMXF1adR4OuSrtflgRfPAnbW2K+6vkr1tnSmmCzzK
         MtPrjWVwowaCDW0Xu0T0tyTxd0DOGnP59RbbNMyuyK4U7M/r5Wocbo09nnmObl49fy12
         HLibI7ajrC9IpZkDBS5FUToZFq2RsMZIaaTo1L7I/W8nRJVHjQaByHHhPIGcMxVntdpU
         pB2nLRWfkzewPt5+YFGGZOepowD0vkxbWnRSZBRmueP2gTQ/XuUOoZ6tUb2cfWDe09pu
         31lFnz+E7FMmAhLWjPF4kQpnxgLqJREevsuHDz00eCHdcnuxHgUhQjHL6bc6QF/KoHRM
         Qifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693593; x=1798298393;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvgWGE1heOI4tyUaaU/vO3tyTPVuuZNUgKYRylF8JVo=;
        b=SP4/BLx3WEkuTrT/dc8/j3ox+WhJLt7WZUJ7a+0DvkVppuQL0iBX26W/gv6V6IBWoP
         VJltQPydiwWAAQXD2wSrU3ZaCIM602IMhgfU6YCboi/vnI33gryZyGuw75lzp7G6BJ9S
         rRn02eghbda9hO4xPYXvIh1hKkwKf0GmWNQYsoNka0I/PP0+yE46wv0YL0jS9zxYE1CC
         wWgOab6XwSumv+qT5k9T7qmBCxOhrC1sZv9/cjHfC6yXoXYkZIxTB6BdEX82ZqtUg/cM
         hXaEYmXUDimeLL1/Bg1lf89ispfHjy208iQ7Hbv/CN/DlH1Y0fLaeVTynVMXECGwdyjn
         DJCQ==
X-Forwarded-Encrypted: i=1; AL+hErFqQPE8eayuvfKoarbullHysRLRhuL8/fUqxs8+DQRbzeBqmoK5k3mne69e8lzT6Pa83v8ycT0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHCL79ordm11mQHCCU3vqW+79wJLoG5GpI9XPKHSh7NXaHMID6/
	flEf2ibB9WSSXCgm1KacRv81WhPNqtRUZPoBTPRnmPtGi5IVGZFiM6dpZaI4Uyr3xeP2Izze4Pi
	ehrS7TRWZIQ==
X-Received: from qvzm3.prod.google.com ([2002:ad4:4a03:0:b0:924:2594:432a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:2f02:b0:921:c407:de43
 with SMTP id 6a1803df08f44-9246ed95cb3mr31306096d6.28.1797693592421; Sat, 19
 Dec 2026 07:19:52 -0800 (PST)
Date: Sat, 19 Dec 2026 10:19:51 -0500
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
Message-ID: <willemb.33fc2afa6b1b8@google.com>
Subject: Re: [PATCH net-next v4 0/8] Add Northstar FA TCP/UDP NAT offload with
 per-flow bridge validation
From: Willem de Bruijn <willemb@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, andrew+netdev@lunn.ch, andrew@lunn.ch, 
	bcm-kernel-feedback-list@broadcom.com, bridge@lists.linux.dev, 
	conor+dt@kernel.org, corbet@lwn.net, coreteam@netfilter.org, 
	davem@davemloft.net, devicetree@vger.kernel.org, edumazet@kernel.org, 
	f.fainelli@gmail.com, fw@strlen.de, horms@kernel.org, idosch@nvidia.com, 
	jonas.gorski@gmail.com, krzk+dt@kernel.org, kuba@kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, olteanv@gmail.com, pabeni@redhat.com, 
	pablo@netfilter.org, phil@nwl.cc, rafal@milecki.pl, razor@blackwall.org, 
	rdunlap@infradead.org, robh@kernel.org, skhan@linuxfoundation.org, 
	willemb@google.com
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
> Changes in v4:
>   - Rebase onto net-next/main at 06497eda6e95 ("net: dsa: netc: Hide
>     multicast entries from FDB dump").

Did not apply cleanly. Also not at this SHA1 when I tried manually.
Not sure what went wrong.

pw-bot: cr

>   - Add Reviewed-by: Rob Herring (Arm) <robh@kernel.org> to the binding
>     patch. Its schemas are unchanged from the reviewed v3 version.
>   - Drop the prepended Broadcom tag link-local prerequisite, now upstream
>     as ae8e5ef9fa9e. Keep the four remaining independent prerequisites
>     separate from the eight FA feature patches.
>   - Adapt the ownership prerequisite to the synchronous flowtable purge
>     introduced by net-next. Retain one-shot teardown and release the
>     admission bit after inline destruction as well as normal GC. Add a
>     regression that fails before this adaptation and passes afterwards.
>   - Allocate DSA_TAG_PROTO_BRCM_FA value 39, following the new upstream
>     LAN9645X and RZ/T2H protocol allocations. Resolve the B53 and test
>     integration against the new baseline.
>   - Preserve the edited v3 commit messages, refresh per-patch changelogs
>     and repeat build, KUnit, binding and exported-mail validation.
> 
> Changes in v3:
>   - Replace the FA-only binding fragment with a complete BCMA GMAC
>     schema referencing Ethernet and MDIO common schemas. Reject unknown
>     properties and remove the exact unit-address constraint.
>   - Replace global FDB notifications and namespace-wide generations with
>     per-flow bridge-path validation during GC and admission. Retain
>     validation-only routes for software bridge caches, including
>     hardware-capacity fallback; leave other MACs and bridges cached.
>   - Keep bridge learning and packet lookup unchanged. Document recovery
>     through GC and queued hardware deletion, including transient loss
>     while a moved client's old owner retires.
>   - Split the cached-owner API, bridge GC and STP accessor preparation.
>     Pair the STP accessor's READ_ONCE() with WRITE_ONCE() in br_set_state().
> 
> Changes in v2:
>   - Support the usual bridged-LAN router layout and software members,
>     with shared source guards and ordinary LAN switching preserved.
>   - Validate actual cached routes and neighbours without creating entries;
>     obtain the authoritative reverse peer MAC for ingress guards.
>   - Strengthen TCP control, next-hop, route-policy, low-MTU, exception
>     guard and notifier lifetime handling, and expand qualification.
> 
> Dependencies:
> The base-commit trailer identifies the net-next snapshot. The four
> prerequisite-patch-id trailers identify the independent fixes supplied
> in the accompanying dependency bundle, applied in this order:
> 
>   net: ethernet: bgmac: validate RX length against the DMA packet capacity
>   netfilter: flowtable: do not forward frames not addressed to the host
>   netfilter: flowtable: retain offload ownership until deletion completes
>   net: ethernet: bgmac: update netdev MTU after changing the MAC
> 
> Fresh validation of v4:
>   - 39/39 combined QEMU KUnit cases, including the synchronous-purge
>     regression, cached-route/FDB checks, source guards, RCU STP reads
>     and Broadcom tags. The standalone ownership suite passes 4/4.
>   - ARM W=1 module image, full module link/modpost and targeted built-in
>     and FA/bridge-disabled builds. Existing unrelated full-build warnings
>     are recorded separately; changed files introduce no warnings.
>   - Binding meta-schema, YAML lint/style and both compiled examples.
>     Both schemas match the reviewed v3 content byte-for-byte.
>   - All eight feature patches pass checkpatch.pl --strict without
>     suppressions. All four dependencies and eight features replay in
>     order and reproduce every intermediate tree and the final source.
> 
> Earlier hardware qualification on BCM953012ER / BCM53012 ran on December
> 2, with binding qualification extended on December 9. It covered TCP/UDP
> SNAT and DNAT in classic, software-flowtable and hardware modes; payload,
> checksum, TTL and raw-key checks; unrelated FDB churn; continued-tuple
> movement; mixed software/hardware forwarding; and ingress guards.
> That hardware campaign has not been repeated on the v4 rebase. No fresh
> 24-hour soak or actual WLAN-radio test is claimed. The prior software
> bridge member was emulated with veth. BCM4708/BCM53011 hardware, every
> physical LAN port, FA2/FA+, PPPoE and maximum throughput remain outside
> this qualification. Register access still depends on the bootloader's
> GMAC3 state as documented.
> 
> v1: https://lore.kernel.org/all/20261116222519.1416501-1-florian.fainelli@broadcom.com/
> 
> OpenAI Codex assistance covered implementation, tests, documentation,
> lab orchestration and submission preparation. For v4 this included the
> requested rebase, conflict resolution, the purge-path regression and
> adaptation, validation and this cover letter, using kernel sources,
> the existing series and supplied review feedback.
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
> base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
> prerequisite-patch-id: cc5740b3c0df34f00a185bc49b48af0de0b4f246
> prerequisite-patch-id: 4a2aa7a8f7a1670091364bf8856b1286bdd4e371
> prerequisite-patch-id: cca662d83a3dd8c491d79fb30258117d2e73d74d
> prerequisite-patch-id: bfc2b85226ebd6baac17d44e5909873c908e821c

