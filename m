Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679653;
	b=PcZbH/CXOFti6aBUtrtvS8+J9mRdfVMtMSE7mYA8nRxs2QbT8qtOpcD3H1T3jNteTmwt
	 AeZs30m3W/lSXrF0emdQBP0i+2zhHRivZUFVesFOyM9ZVW35l1+XkexBQHf/ejiR8e9b3
	 xFSrpq8OrM5wwwQWaIEsQoesDoAR3j4Ew5c8NhdTsg3bWiobwTyFyq0Qp0RiK4m6nyeXR
	 Ah1wnXVJ27hTCkP4GaBvpbY6mVvVbHMvcKGQE7WiRXhTiySzEw1yC2rf82AIUay+z4EKM
	 iUyYziJ2GyG9RyRKUtskEBc1hm13Ag4kCF+aNWXhiL+CBiKd1cUdBWHVDPv52WjuuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nEiwh9PHq9gpyqzd1sA38+M0syBudOf8gDvWs70FuZM=;
	b=dehm/qZRdJL96D3lHTUIi9tZvBBtiPW+1O2Y7zNqh8v2fLdYu/meJ4IkjYSsoiuVT9NS
	 HXita1PLsvCO86LOeystg+c7pqCPHsDsWSmcZOY5Mf3u+V8zgpaFUAdqo+Z3PH9fmrRms
	 W83VogGbZ48yRaVRgYBEA6jRlj24bhQoR2YOjjix6Kru63N8tn/2b9m/9abIqkEtz0g1J
	 hG1Y0qamxNJ/mXgxf8EL1a0kHk2pNJ0slZSxilTiy3rhKkNW+07oeTA+QgDvvnFSI3z89
	 osC+gI3KAXotsKCL+9Js80EuJNEO8oeGx+CrmIi4yan/SNx7SuhqsDa29FqwaqQgnuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jXDrjsrK;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC8D606A333
	for <bridge@lists.linux.dev>; Sat, 19 Dec 2026 11:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC8D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jXDrjsrK
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c567aacc198so478338766b.3
        for <bridge@lists.linux.dev>; Sat, 19 Dec 2026 03:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679651; x=1798284451; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEiwh9PHq9gpyqzd1sA38+M0syBudOf8gDvWs70FuZM=;
        b=jXDrjsrK9EcTLiky+JS8DYBMyJ+AjN+a/5gmAnYMbyflfcJFOxmI7wmpjQk9j3ICRg
         enCc0jOi+bS+YQ9Edzz4TgCzIPE1Cu/xf2rD0ydwDM2pOGthuHHpaQOipqErLkQduPkE
         VUrmN8H3lJuKvLTYGza1cW2quBmzRSWubuBotGuFLuJ4rAz/YClIFpAXsCf0aDFRaW3p
         J8NzSfcLgOmjbjmg7k4jvL2dROanYafQ6dOyKDBcE8rqs0X3nEQIWc/MzrXKVLOtGFMG
         9TTfuHUknlnxn2JDbDnmmLiubb4y8ySYiqm0AIkoS3zfOFxyJcT1rlSs4lw1F9en2wrs
         oVkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679651; x=1798284451;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEiwh9PHq9gpyqzd1sA38+M0syBudOf8gDvWs70FuZM=;
        b=tQuQaZmnfcxa3Y5rH6cWGXBVRpenQn+qgUoOiyUajeerkKzlhaAivMpasxhcGulTfr
         +7TxhMxesiYtjSoQEwtrkst/WeBm81jUBSprfRZVOUOaNtaGf81whg1dklD2QzIPVAPN
         8f0q24NolJGJQ04Fp2S5Dbfic82CED0GLufncQ982a3Eopa/eoVpCQQBc35YVDFi9rLA
         7BtbgWo3ryPfK8XglGWqzyLDpRyVuzCQZWRquwZSwAhySbbZ/rWeWK40OJk4TWcQMCNt
         mers+w0Oi8VawgOb0zDIvAER6hgdy4tImA8SJnEePzs8Qgud3Kl0vdTaFvswK+b2fKJx
         pvwg==
X-Forwarded-Encrypted: i=1; AL+hErHf6J+u/TtrQClkQcInnEnaftIujlqHFKRJDgocdnhncJVbPoYDee8c7WLew3ZqdaEWf1RUSMs=@lists.linux.dev
X-Gm-Message-State: AB4q+uEgQIZYVtn+m7z4w7m5QJjzKjspUXoi6llg7JUkVsXMPUxl0o1v
	jXt5lRAnNANH/OR9KKmiWDOFBP/wuRhRRMyqy74mlMOYRQiMiowvEvGmguUEyN+TPQ==
X-Gm-Gg: AZFdTZcHYc0Q+BxhtC19aFEQCo8gpD+WEsZXLPn9b7WA3QEAw4cWOD3Jf225NeQ1bUs
	/IaxHZI0N49vJIBxZt3rzzS/WxKMMIY0bsPUmDp98IEVoDf+/w4A136yNkYgcPrBzItAINXPu1l
	lwyG+kWpUKB7adkkQNDZl6OH5ZFrQ+m7CIH4z7DPNMM6WQv5MzzjYP9b8gSNCNtlna0ww97oNoo
	yGbuEqJ/aQpfcYB1Lx0bIMEEnmVxA4ZAkGlKmqM5gPd3lbrVAx5lnidLDYSxtiLWHdGJOhOns4T
	siVT/OTV1px7jaWXied/PjUFY4AyoODEZCjzrlBjRt2MP+M6TUMlQ6Gb1YJSe0yGmyPfbll17T3
	sniSGXWqx9UIAzdqJR/w5fL1tnM2MCoBh7de3/4+v5dF+lnHksOT6sB8++aVtoLHvoV+AJ10K34
	qA5hQPcIWXTDbhzdkF6d6yn29XxZw2js+BnYpQHl+uzueSayGCUzct5U1TU/njWzaYYo/PtAFKV
	5jg9nzIAQ3y5CvzHB+A+fdLsBt13b1lUUwegUmXur5Ka7r3sbIa+hus9H1dl+lzr8lLZdimaB+J
	0hWunF8wi07DXW6eZK92x8j7Hrye8qY3zpOMR8ocICnbb6jbg5guvJ95NKXK3xX1yrmqZvbuDZF
	qoroU78X/X0vKMiwOtd8NcjhUwUAvK0x4Jrj9cDgN1/oq0ayPhxSZR2+VK99UarSDS+d86Yoe8i
	5A7rSzu5n+e9eO8L+7dNoHJ9LpMk88IoPtDs49fAByEcQ+271/oVVChjXaWTDDeNKQ+ptrF3Ob1
	KDdKh8xfZC1MBp8RMtFPlmKawocG4rZFvYsqea1hlvWAl1CeR+L1oZaOI1hs5H2Xrp7AM2lKCdB
	P8I/3rOV6ZKZb2XMfBE6RnH9TXzqEGzVEQ==
X-Received: by 2002:a17:907:3e10:b0:c34:e9fe:82ed with SMTP id a640c23a62f3a-c599c68f6e7mr70443966b.28.1797679651300;
        Sat, 19 Dec 2026 03:27:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de47sm33560566b.70.2026.12.19.03.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:27:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v12 0/3] netfilter: flowtable: tear down bridged flows on layer 2 roaming
Date: Sat, 19 Dec 2026 12:27:27 +0100
Message-ID: <20261219112730.2589380-1-julius@bairaktaris.de>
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

A flowtable flow that transmits straight to a bridge port keeps sending
to the old port when the host moves to another port, for example a Wi-Fi
station roaming between access points.

The series depends on Pablo's "netfilter: flowtable: cache destination
hw address for XMIT_NEIGH type" (v15 3/4), which is not in nf-next yet:
https://lore.kernel.org/netfilter-devel/20261217004214.3393410-3-pablo@netfilter.org/
It is based on nf-next-26-12-19 (d0d3b08e29cb), which has the other
three patches of v15, with 3/4 applied on top. 4/4 went in before it,
so only the context in nf_flow_queue_xmit4/6() differs from the posted
patch. The fdb check is done next to its nf_flow_dst_check_gc().

Patch 1 is a bridge fix the series needs: br_fill_forward_path() fills a
path to a port that does not forward (STP blocking or disabled, an MST
vlan not forwarding), so the flowtable transmits where the bridge would
not. Patch 2 makes the gc tear a flow down when the fdb entry moves or
the port no longer forwards in its vid. It is Pablo's patch with my
changes on top: it keeps his authorship, his Signed-off-by from his
posting and a note of what I changed. Patch 3 adds selftest cases.

The gc finds the bridge port from out.ifidx through the vlan devices of
the path and the bridge from the port, and looks the entry up in the vid
the forward path used, which the tuple keeps in out.br. With two bridges
on the path it also checks the outer one. struct flow_offload_tuple
stays 128 bytes and struct flow_offload 312 bytes on x86_64: the vids
and the outer bridge bits take the four bytes after out.stale. A gc pass
over 2000 flows, 1021 of them offloaded to a bridge port, took 200 to
222 us with the series and 117 to 125 us without it (median of each of
three runs, no debug options), and no flow was torn down.

Florian's "netfilter: flowtable: revalidate cached bridge destinations
during GC" (net-next v4 4/8) also tears down a flow whose bridge port
changed, for a path through one bridge without vlans, by walking
dev_fill_forward_path() again; this series checks the fdb entry in the
vid of the flow, through vlan devices and two bridges, and the
forwarding state of the port. This series does not check the source
MAC; Gleb's "expire stale direct source MACs" (RFC nf-next v3) does, and
Florian's patch does for its case.

Tested on nf-next d0d3b08e29cb with v15 3/4 in an x86_64 guest with
KASAN and PROVE_LOCKING: nft_flowtable.sh passes three runs out of
three, including the twenty roaming cases in both of its passes, with
no KASAN or lockdep report. Without this series every roaming case but
"del" and "age" fails, the two tunnel cases included. net/netfilter and
net/bridge build without warnings with W=1 (x86_64 allmodconfig), each
patch on its own, and with BRIDGE_VLAN_FILTERING off.

I used Claude (Anthropic) to help write these patches.

Changes in v12:
- rebased onto nf-next and Pablo's xmit series v15: the gc checks the
  fdb entry after nf_flow_dst_check_gc(), on every pass rather than when
  out.stale expires
- the vid of the fdb lookup and the outer bridge state are one 32-bit
  bitfield (struct flow_offload_br) in the four bytes left after
  out.stale, so the tuple does not grow
- patch 2 says what two stacked bridges are for (Pablo's question on
  v11: a vlan device of one bridge that is a port of another) and why no
  third one fits
- patch 1: br_port_forwards() has kernel-doc

Changes in v11:
- rebased onto nf-next and Pablo's xmit series: the gc checks the fdb
  entry after his nf_flow_dst_check_gc()
- selftest: the host roams below an IPIP and an IP6IP6 tunnel on the
  router; Pablo's series offloads such a flow as direct xmit to the
  bridge port

Changes in v10:
- the tuple keeps the vid of the fdb lookup (out.bridge_vid) instead of
  the bridge_vlan bit and the port pvid: a bridge vlan that leaves the
  port untagged is popped from the encap stack (DEV_PATH_BR_VLAN_UNTAG)
  or never pushed (DEV_PATH_BR_VLAN_KEEP), so v9 looked in the pvid of
  the port, which is another vlan when the untagged one is not the pvid,
  and kept the stale flow (Sashiko). This answers Pablo's v7 question on
  bridge_vid: no bit can recover that vid
- the gc also tears the flow down when the port stops forwarding in its
  vid (STP blocking or a disabled port, a vlan removed from the port,
  vlan_filtering toggled); v9 kept sending to a disabled port and in a
  vlan removed from the port. The new patch 1 keeps the forward path
  from recreating such a flow
- with two stacked bridges the gc checks the outer one too; v9 checked
  only the bridge of the transmit port and missed a move on the outer
- selftest: vid 10 untagged on ports of pvid 1 through a vlan device on
  the bridge and through the bridge pvid; a move from behind the inner
  to a port of the outer bridge; the host's port disabled; the vlan
  leaving the port; vlan_filtering turned off before a roam
- selftest: the IPv4 roaming cases turn IPv6 off on the host, whose
  router solicitations crossed the bridge and refreshed the entry the
  "age" case waits to expire (2 of 8 runs failed)
- selftest: lines wrapped to 80 columns, namespace names initialised
  (NIPA checkpatch and shellcheck on v9)
- Cc coreteam and linux-kselftest (NIPA cc_maintainers on v9)

Changes in v9:
- reset port_vlans at each bridge in the forward path, so the gc checks
  the bridge the flow transmits on: with a vlan device of one bridge
  enslaved to another, v8 counted the vlans below both bridges, looked
  up the bridge port from the wrong device and read past encap[]
  (Sashiko)
- selftest: a bridge port that is a vlan device of another bridge
- selftest: the roaming cases give socat five times SOCAT_TIMEOUT, as
  roam_stop() ends it; on a loaded host a case took 109 s and the 60 s
  timeout ended the transfer before the check
- authorship: Pablo's patch is credited as such, with his sign-off from
  his posting and a note of my changes, instead of Co-developed-by; his
  paragraph on the switchdev notifier alternative is back in the commit
  message
- rebased onto current nf-next

Changes in v8:
- drop bridge_ifidx and bridge_vid (Pablo): the bridge port is found
  from out.ifidx through the vlan devices below the port, the vid comes
  from the encap stack (bridge_vlan bit) or is the pvid of an untagged
  port of a vlan_filtering bridge
- the fdb check sits in nf_flow_dst_valid() next to nf_flow_dst_check(),
  the hook is fdb_valid_dst() again, and the comments Pablo pointed out
  are gone

v11: https://lore.kernel.org/netfilter-devel/20261121205535.1888592-1-julius@bairaktaris.de/
v10: https://lore.kernel.org/netfilter-devel/20261115005555.645727-1-julius@bairaktaris.de/
v9: https://lore.kernel.org/netfilter-devel/20261108155344.35845-1-julius@bairaktaris.de/
v8: https://lore.kernel.org/netfilter-devel/20261017235849.1066624-1-julius@bairaktaris.de/
v7: https://lore.kernel.org/netfilter-devel/20261014235628.197976-1-julius@bairaktaris.de/
v6: https://lore.kernel.org/netfilter-devel/20261004171605.3544792-1-julius@bairaktaris.de/
v5: https://lore.kernel.org/netfilter-devel/20260914072541.897040-1-julius@bairaktaris.de/
Pablo's patch: https://lore.kernel.org/netfilter-devel/20261014210256.1573072-1-pablo@netfilter.org/

Julius Bairaktaris (2):
  net: bridge: fill a forward path only to a port that forwards
  selftests: netfilter: nft_flowtable.sh: roam a host between two bridge
    ports

Pablo Neira Ayuso (1):
  netfilter: flowtable: tear down direct xmit flows when the fdb entry
    moves

 include/linux/netfilter.h                     |   7 +
 include/net/netfilter/nf_flow_table.h         |  21 +-
 net/bridge/Makefile                           |   2 +
 net/bridge/br.c                               |   2 +
 net/bridge/br_device.c                        |   2 +-
 net/bridge/br_forward.c                       |  26 ++
 net/bridge/br_nf_utils.c                      |  35 ++
 net/bridge/br_private.h                       |  14 +
 net/netfilter/core.c                          |   3 +
 net/netfilter/nf_flow_table_core.c            |  68 ++-
 net/netfilter/nf_flow_table_path.c            |  27 +-
 .../selftests/net/netfilter/nft_flowtable.sh  | 390 ++++++++++++++++++
 12 files changed, 591 insertions(+), 6 deletions(-)
 create mode 100644 net/bridge/br_nf_utils.c


base-commit: d0d3b08e29cba02a8816d3e1e6091d80ac2aa244
prerequisite-message-id: <20261217004214.3393410-3-pablo@netfilter.org>
prerequisite-patch-id: 6061547e1c64ac7b36667cf221d7b1eef9152db7
-- 
2.53.0

