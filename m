Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535520;
	b=3MtfgkoMl+X4aCzDEprmhcZmLDJ+9o2YEibN5nmY1QwRg/s+hrwQhKeEDBKuM+zz69EG
	 MmwNAbBJHTHwjcHuVAQhVgjtltwI4KZ3CKbSCuOqEezQV/yCjHju8+bnswbEhOkO5ygUf
	 BjycG1O3c6VRlAkcDOgti0n/44My4fiykG7zMlbyBhjVD7lfuxUcSmgiva1jANApwGfKJ
	 VymDfdLZoBmjgN51Tz0xRi/HvhbMYpPHhoHgqSUHuKPbEmZ4Jt8+EQ+jPsCnCddKw2uWz
	 8KHYfj6EBpc8omAGfUylrr/GGFmzesJ5CrFRYJcS055uxcQsbrZ8pEaREJSeep+u+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535520;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
	b=OSNeo8diKvQ2ESDSMLpV8NbEPSlyUmLOyDahjRhiojPLshhHClEFKC9mnt7x/G9raod9
	 Ktl5PcGbDAjTFOL+67T/e1Tq7EoEzTVWcxPdPYGVLf3l9xUEIdnJmN9LlEkh1mK5B0dez
	 tyaczY3HE5d2Jj3E7hcOA11EYzQSj7rSTPx+pUz7DgGKs6dfRO7W/ADHJ6WBB1TG1hQJY
	 3+/lV2JUwU5zgdD4VvDesRC7nSqjLNipk1yqq+RuJOycGDBjBTRBr6IGQTXvd0AMimcUQ
	 1qMLFrcJD/eHku4b/Ar2NRQWzt8tEgPMTnJRQzpO357vbhIHS89h2ACkUqPkbpQ70Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aDlnjxoE;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096C3606A696
	for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 19:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096C3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aDlnjxoE
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f56797e5c1so956175ad.1
        for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 11:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535518; x=1798140318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
        b=Pg5w7RaaXlT+HbbExvblUPWUlqUYJ7vfZH3yzb2PKBJVHpJznLIqGmU4Dc+dMSFA+u
         cJQR6zE9ib+XSmTcaicG1aGxUDfun5YHH6CAWAj0eqUcEGnpmfxliQQpxXBh12i7eqDA
         FeHiUQCNfazHIHevHrgPnvFtoUNgvNY3gEyh6lO/dV/U0dVeRNA0edKU2iPGwJHFSRAH
         wFwdQN3ntarlLePiylSmjg1uVzVUYylIg2vXo5/ZirG6srnvb2K6epFo/IX6surwTfx1
         /XMvxoHNVkd1uAlhB7Y36UqK6D/yK8rxTi7UQRvEmHTu+6Iq8rQQeyxWg9qJ5DZQzO1h
         495Q==
X-Forwarded-Encrypted: i=1; AL+hErH+hhQH5+ypSOoUUlTjfwYrsOP7p7kmGLlQR1ZZmhPa9F+k/Ea540uMfS7SFnUR++9veKUi4Nk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFnax3HNFYz00MosvJu2kkfe3VLbycgg+8BiOmxhloZAOuhlEbi
	WAvSzTLU7RlxE7/YXSY9fTiIKD/Um+ZwLeSIsWKOF/JMM6hqe1PPX6ak6RLvWllR5yRX3qAzRQz
	F9gR5yi7GDhVwfAFLcCjKmBcMxTzOGHYfm11eefFpzl5v10ZClJZr0DSR+0XCORdpA7SkWUTGCY
	ZicgCzRFAA541AIiPG0XrFmlQhreYcf5eeP8UnMF+Qd4A99cCcHZgaKcvrS/ZyPTNWFEPhuBI/y
	z+M5j9Q8i4JAKvm
X-Gm-Gg: AZFdTZcVtYFXfE3mkDo3mMdSgENxVsDOr0zM9DpIDywfWwAze9MeGERfVlOmxDYruvZ
	v0KeLslZHsSLrLYX+JvbyWaL9Ce8pEAVJZwuF19HHg0NpWnWUdlhTwv5STfUOn03r0Ru2mrzvY6
	PVfKEzxB1DgKuZmXwCQuyZEgtmz6B5uOvxIbINwMGWh5e5A3ThAvET9rsj2dm2Nnh4lLM9mqt5T
	KghHomo5Cebbbss1i5ntbRjbLF0AqrSIAleh+XOVhoc3/PtURixVjsKvLEQBf2aJ0s62z9EDO5t
	RaKTWY3zWF93LVaFDedPnJYlD7OCbNUA0XVzPnuzC8Dc/RDtE1JzZyQHLzsAYsSL8By76oZAVp4
	Ds7liSkX6t1Ba+P1FGxD76QFaZUySqJzOA+ziprzVcqenB8Z05HBO+5j71GA5PFv3+jITT04mlB
	hd4ByBU7jM0Jgz+xJ7fiSMQ6svqGUlJLv+jLe5QK2a4nJrJ2CGsfk=
X-Received: by 2002:a17:903:32c8:b0:2f5:335:9ccd with SMTP id d9443c01a7336-2f5488db83amr25038805ad.5.1797535518236;
        Thu, 17 Dec 2026 11:25:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509a2df67sm3742175ad.19.2026.12.17.11.25.17
        for <bridge@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210bbc04abso19879446d6.2
        for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 11:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535517; x=1798140317; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
        b=aDlnjxoEqWes/ed8DqzRA4UITJNPNpB78uW8bURKQTDLMOsqG4Dr3w8NtVEjur29mY
         t8qUYGY1h8WvfhzpLLxAzq3VL4tSp/IrOOT1gWQCWGcYIBap5lgsdxSeFdedm9+GPRKY
         QLVFs+luRrOuS7B30KVDBhYcsJEq5SmUyCJIk=
X-Forwarded-Encrypted: i=1; AL+hErHJH/GTwQ+/IB7gj2DcLTWUaMSvJEmZE5uWNjz8wagbnNIg54/p3DCYmndDO0ROEK4AGAW0JlA=@lists.linux.dev
X-Received: by 2002:a05:6214:1942:b0:924:4a58:456a with SMTP id 6a1803df08f44-924534e3c5cmr57368106d6.39.1797535516909;
        Thu, 17 Dec 2026 11:25:16 -0800 (PST)
X-Received: by 2002:a05:6214:1942:b0:924:4a58:456a with SMTP id 6a1803df08f44-924534e3c5cmr57367346d6.39.1797535516308;
        Thu, 17 Dec 2026 11:25:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:15 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	f.fainelli@gmail.com,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	rafal@milecki.pl,
	robh@kernel.org,
	andrew@lunn.ch,
	bridge@lists.linux.dev,
	corbet@lwn.net,
	coreteam@netfilter.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	willemb@google.com
Subject: [PATCH net-next v4 1/8] dt-bindings: net: describe the Northstar flow accelerator
Date: Thu, 17 Dec 2026 11:24:50 -0800
Message-ID: <20261217192457.2164510-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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

Describe the BCM4708/BCM53011/BCM53012 accelerator register resource and
the GMAC2 consumer phandle. The accelerator is inline on switch CPU port
8 (IMP0); GMAC0 and GMAC1 bypass it. Document the additional port 5
(IMP1)/GMAC0 CPU connection for exceptions that cannot safely traverse
the inline lookup. Keep existing boards unchanged unless their topology
explicitly opts in.

The accelerator registers belong to the AXI MAC + flow accelerator block
and sit in the 4 KiB BCMA window of the GMAC3 core, outside of the range
described for the GMAC3 node. BCMA GMAC nodes have no compatible string,
so select the controller schema when the FA phandle is present.
Describe the complete node using the common Ethernet schema, one
required register range and the optional MDIO child. Reject unknown
properties and inherit the common Ethernet node-name constraints;
document GMAC2 eligibility without encoding its unit address.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase onto current net-next/main and add Rob Herring's Reviewed-by.
    Keep both binding schemas byte-identical to the reviewed v3 version.

Changes in v3:
  - Address Rob Herring's review by replacing the FA-only fragment with a
    complete BCMA GMAC controller schema. Reference the common Ethernet and
    MDIO schemas, require one register range, and reject unevaluated
    properties.
  - Remove the exact ethernet@26000 node-name constraint and use plain
    descriptions. Keep the GMAC2-only physical connection documented and
    add a complete GMAC example.
  - Validate both examples, 176 GMAC nodes from 44 existing Northstar board
    DTBs, standard MAC/NVMEM/PHY/MDIO properties and malformed cases,
    including the old unknown-property acceptance reproducer.

 .../bindings/net/brcm,bcm4708-fa.yaml         | 52 ++++++++++++++++++
 .../bindings/net/brcm,bcm5301x-gmac.yaml      | 55 +++++++++++++++++++
 MAINTAINERS                                   |  2 +
 3 files changed, 109 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
new file mode 100644
index 0000000000000..69dcfd060589b
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm4708-fa.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCM4708 and BCM5301X flow accelerator
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description: |
+  The flow accelerator is part of the AXI MAC + flow accelerator block, which
+  also contains the four GMAC cores enumerated by BCMA. It is inline between
+  GMAC2 and switch port 8 (IMP0); GMAC0 and GMAC1 bypass it. The GMAC2 BCMA
+  Ethernet node references this register block through a
+  brcm,flow-accelerator phandle. Miss packets carry a prepended accelerator
+  descriptor in place of the embedded switch tag.
+
+  The registers are in the same 4 KiB BCMA window as the GMAC3 core (the
+  loopback port of the block), above the 0x800 bytes that the GMAC3 node
+  describes. The accelerator is part of that block and has no clock or reset
+  input of its own in the device tree.
+
+  Switch port 5 (IMP1), connected to GMAC0, provides a second CPU path for
+  exceptions that must bypass the accelerator, including TCP control,
+  low-TTL and oversized packets. Describe that CPU port with an ethernet
+  phandle to GMAC0 and an internal, 1 Gbps full-duplex fixed link in the
+  switch's ports node. Port 8 remains the data connection to GMAC2.
+
+properties:
+  compatible:
+    enum:
+      - brcm,bcm4708-fa
+      - brcm,bcm53011-fa
+      - brcm,bcm53012-fa
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    flow-accelerator@18027c00 {
+        compatible = "brcm,bcm53011-fa";
+        reg = <0x18027c00 0xc0>;
+    };
diff --git a/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
new file mode 100644
index 0000000000000..ecdfda56fb51e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm5301x-gmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCMA Gigabit Ethernet controller
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description:
+  BCMA enumerates the Northstar GMACs, and their nodes have no compatible
+  string. This schema is therefore selected by the brcm,flow-accelerator
+  property. It describes the Ethernet controller, including the optional
+  inline flow accelerator connection on GMAC2, connected to switch IMP0.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+select:
+  required:
+    - brcm,flow-accelerator
+
+properties:
+  reg:
+    maxItems: 1
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+  brcm,flow-accelerator:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the BCM4708, BCM53011 or BCM53012 inline flow accelerator.
+      Only GMAC2 (BCMA Ethernet core unit 2) has this connection.
+
+required:
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@26000 {
+        reg = <0x26000 0x800>;
+        phy-mode = "internal";
+        brcm,flow-accelerator = <&fa>;
+
+        fixed-link {
+            speed = <1000>;
+            full-duplex;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 592552cd8bee5..d5c9d5914c9c2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5675,6 +5675,8 @@ R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/brcm,amac.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 F:	drivers/net/ethernet/broadcom/bgmac*
 F:	drivers/net/ethernet/broadcom/unimac.h
 
