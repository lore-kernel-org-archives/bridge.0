Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257494;
	b=Sa/7SYu8ukkK4pYs1X4jfx0ayhHyv6BAOPeXvrMQGiSfPNeM2o67zk9p57rvtCDW5weN
	 gRerqarl98S2Ax1iGK7APhxTd/HhCMFicIpBGG9oSUKs4saKs9vbea/FGNlm2Y4wUflxR
	 wPEBqNExrzbOE64PtfEpmLnijfGYafyrvssVyQxbr6yVZENeN6aYIzFQFpaI6A0nKsXL+
	 YjjuKWulWyvkHlJHD2iGGsc+97rOPw3zVtgWkIIibY/HA2ZE/npo6SGbUSYOj8qspvVB4
	 qotpI8vJBuCZ9yyCJE2ZFBbPao5GXDMRe+LewwaKc3LQ4ELJf6ibS5rvCh4GLTuWXeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y3dVUBPzaWJeD6xU/RCm9wCkkRWNgli0LPao3iAG53w=;
	b=y+qE5bRNIyqgjQUU2tT1YshMSSSvSD6O7JEK4AFA2vGpvPJAZh1f+maJ33U1yxaLsf4l
	 KAxvBpYtcLWH7DXUNPFv8oo9XZV8oELxm4K+51Sr/Su+9NOrgyEd/WrWbZeAqR8g6JwVa
	 1xdcx9Gc81KbXA0D38kqyyZW4LSUNiMu0FrkC713ZnUXcy5ndKCIsK64fIGZ0uDblKflU
	 9Bt+WpExqbENpHByIa5KctkP7P4TK3gfQaAVgJPQdmpvrMLQL2iK3fNtpdUlh84g4H/xE
	 IwwnGBdV0t7sRr6txq8m/2mrplBUB2GyZM0ZFt1YJiWoroizOeq3q73anCp1D2sUWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwkHqKwe;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFF0606A32C
	for <bridge@lists.linux.dev>; Thu,  3 Dec 2026 00:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFF0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwkHqKwe
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so7333161c88.1
        for <bridge@lists.linux.dev>; Wed, 02 Dec 2026 16:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257493; x=1796862293; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y3dVUBPzaWJeD6xU/RCm9wCkkRWNgli0LPao3iAG53w=;
        b=WwkHqKweCvfJ9w91DjzZxaeSdBFMUW2yEd7PdXRzoAJcw6nEslnNdjKTTsqquVfmvH
         2AvLOPvrfedqJMbXQvtBdlyqgQYZ71FFLdxsgPNPOByATaSN7UJBgQpOUW0csf48pvdN
         uHqpdehjBL8iwPB3qP9ig7Q6UFgNFJ2Z4Dsvh1fRzM2Ia1IWbAbGJmOOfLidv8lNg/3L
         ty3XbdaS06TuaGNjKAPdAsMDDxtGJ3/HQcR0xZqjyNH3SCdYdqnycfxD84U4Qo7NDM50
         HRX9uDM0rBtYgC5eo4SzVmIe8iyKcV9gCUsWQm4OhpjJHrKUNt5KRD1k+0axrxmqDihT
         I9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257493; x=1796862293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3dVUBPzaWJeD6xU/RCm9wCkkRWNgli0LPao3iAG53w=;
        b=oKgBbB2ls0l0GKDHt7RjbxEpuooo/yxVY+IAgKink2vSp9pEyOb9q7YX8HGypPjOUx
         dIRkvhyAzTN+U94ORDPkVODy/U2g5EDzthOMp211hv5Uvm9Qk5LV5FYQaAeICInK1RFS
         lLtk91D7TN7p/cZWjoSWbZHzTg7SJp+/5pGOwxM3Vpcf5UCW4JWH6PkILYKTnbzQucDd
         1EtUZkXzHosAM02asJWQbCIUKBLk6czmX/YerodRrDhfXgZb29ok5Mw7iZibnnJ9ylWw
         VzEIuPF415fcwGI5ZUoN8yyDfw/HkiobLN7J4QwaYO5vpDHngayxWyLoAlGTgZB65nsI
         mRnw==
X-Forwarded-Encrypted: i=1; AL+hErGCYBxSK96anlGsSTpzRmIOGWq14vwjUtqYPmddUrqlCudeoNNkt9SblZAkMKizVP66oOgtGP8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8WwNDnuMX9t6ipk7a6Avs9L8X46Olxzo9njTvWhYMIlmtAOU2a
	7sf8h8WakWO0IrPvNHRZ24sq2FvTK62NIG+ekIF4NFzXWBLKfW20HeM3
X-Gm-Gg: AZFdTZeFbO//6f98BQ3GSANH9VUQ1gWY1Yn5XoPHnw3T52KIQ6O2Ly4V/CXvC5okhx9
	8pIMA+6BsWI8iy3vEinWfPpNNp+LAYpuuEVDUmdkXgHHWI37cJ1qnXIM/89M1nTfF2GhFSbJM16
	NX4btWI+N5wK1F8xDhJuTmvTZ8Y/eSIQ5q5hMcgYD0xrBhMGPDhu0AIZ1e1JgGMJOPXBRXbPKCs
	FSZeW5enQhS190Xuhrt4JpQh4s5PZ6cQIMWf9vuk/P5QI5977P8K3XtupPfvGkK0Xem56aa4Zdd
	7Y/U4kPZjdHwfm8QCV8yvWvVFFi6tdxCyRkDxThotjOQBW6EMyGy7gof7ENNSGU1HDmDTYmqRCf
	F9UZoY+qjzpgY9lpVJnvn0nefc/wQXalZTPZiRUFD7/0SIuvBM/xptbGM0nN0wwE/uQ9bC9+buV
	kOdcKNG0B+/OFn1O64cK3UMtdOHuDIl/GGkzrFXL8B5/BiiYQ6OW/WDsZFnLafqKgPo7L9qV3BY
	G7KXSUsaUjZGXUl4bTKrHEwg9EUJPKQDC+ARdJCISPMjc8biqAnIYJFFZWVdRKVl6zn6OmQEVUd
	ee94UX50Iyut1SH/lOEbwkUahIP/tWnzrRTv3GrExEhrTxSid+FhwYKjv1IIRtnPZxyix9kbHkS
	R
X-Received: by 2002:a05:701b:4502:10b0:1b2:539b:496c with SMTP id a92af1059eb24-1b5569050c8mr44442020c88.35.1796257493312;
        Wed, 02 Dec 2026 16:24:53 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm152631634c88.14.2026.12.02.16.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:24:52 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Jiri Pirko <jiri@resnulli.us>,
	Daniel Machon <daniel.machon@microchip.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v2 0/2] net: bridge: switchdev: fix the hwdom state of a port that stops the offload
Date: Wed,  2 Dec 2026 16:24:49 -0800
Message-ID: <20261203002451.517879-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When the last offload of a bridge port stops while the port stays in
the bridge, the bridge keeps the hwdom of the port. Patch 2 clears it,
as v1 did. The LLM review of v1 found that the skip in
nbp_switchdev_hwdom_set() lets a port that stays in the bridge get
-EBUSY, and that nbp_switchdev_add() then keeps offload_count. Patch 1
fixes the count first, so that no commit of the series has that fault.

Daniel Machon reported that the fault reproduces on lan969x and that
v1 clears it, while he prepares a LAG series for sparx5/lan969x:
https://lore.kernel.org/netdev/20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net/

Test: net/main c1c39137dcc3 plus a local change with empty LAG ops in
dsa_loop, x86_64 in QEMU (TCG), dsa_loop with tag protocol none. A
local trace printed offload_count and the hwdom; a local knob made
nbp_switchdev_hwdom_set() return -EBUSY as with all hwdoms busy.

- Leak, 70 rounds: base and patch 1 alone fail in round 64; patch 2
  alone and the series pass 70 of 70.
- A LAG that is a bridge port before its first switch port joins: base
  gives it hwdom 0 and a later port copies hwdom 0; with patch 2 both
  get hwdom 1.
- The same LAG with the knob on: patch 2 alone keeps offload_count 1
  after the EBUSY, accepts the retry with hwdom 0 and keeps hwdom 0
  after the knob is off. The series refuses both tries with count 0 and
  then gives hwdom 1.
- A ping between two veth ports of the bridge, with an offloaded
  dsa_loop port in it: 20 of 20 on each kernel.

W=1 builds of net/bridge/ with allmodconfig, allyesconfig and an
x86_64_defconfig-based config, and sparse (C=2), show no warnings on
base, patch 1 and patch 2. No WARNING or BUG in the logs.

Not tested: a frame with offload_fwd_mark, so also the egress refusal
and the LAG leave window; a port with TX forwarding offload (mv88e6xxx,
tag_8021q); a real -EBUSY (the knob replaces a full busy_hwdoms); an
offload from a second switch; dsa_port_change_conduit(); mlxsw and the
other drivers that call switchdev_bridge_port_unoffload(); team;
bridge VLAN filtering; the error path of br_switchdev_port_offload();
an unoffload while frames go through the bridge; the kernel selftests;
lockdep, KASAN and KCSAN.

Patch 1 changes one case on rocker. rocker_netdevice_event() only
warns when switchdev_bridge_port_offload() fails, so the port stays in
the bridge after -EBUSY, and ofdpa_port_bridge_leave() calls
switchdev_bridge_port_unoffload() without a check. Before patch 1 the
stale offload_count balanced that call. With patch 1,
nbp_switchdev_del() hits WARN_ON(!p->offload_count) and returns. It
needs all hwdoms busy, and it comes from a read of the source. Rocker
can fail the join on that error in a separate patch.

Stable: neither patch applies before v7.2. Both have context from
f76ae12b6ba3 ("net: bridge: use atomic ops to read/change p->flags
(III)"), so older trees need a backport that adapts that context.

v2:
- new patch 1: count an offload only after its hwdom is set
- patch 2: describe the receive side of the LAG leave window and the
  window in dsa_port_change_conduit(); read the hwdom once with
  READ_ONCE() in nbp_switchdev_frame_mark() and
  nbp_switchdev_allowed_egress(); name the mlxsw cases; add the tests
  of the self match and of frames through the bridge
- rebased on net/main c1c39137dcc3
v1: https://lore.kernel.org/netdev/20261124011639.990261-1-koralilgun@gmail.com/

Koral Ilgun (2):
  net: bridge: switchdev: count an offload only after its hwdom is set
  net: bridge: switchdev: clear the hwdom of a port that stops the
    offload

 net/bridge/br_switchdev.c | 70 +++++++++++++++++++++++++++------------
 1 file changed, 49 insertions(+), 21 deletions(-)


base-commit: c1c39137dcc3134010566ff29a81c93124efa539
-- 
2.43.0

