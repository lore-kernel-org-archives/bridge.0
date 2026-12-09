Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848468;
	b=1lABQS3hxsxU3PLekGmRTQr825FBXtQiU2qW9SDxYFf2HmIZWQCD16VdfvAxK8sXLJIG
	 AD62okf1id2Eel3r+r4kM3QjnovcRtuVQm2yno+w3ijbmdHBJgd3fMgm+qn/OLfbpu0AX
	 Ek4TvyvT6qnGo8AYrUg5I/5DkR0qr+ZU+NtdLX3OQ5EB6QI9G8ZyMLwT+9wXrnYV2hc2L
	 6TrOmTjcjKuNSgCVGbcEsEI1uM1S2XOdQpeYNC1tZ+PI+pcHKsco5KNruoOOW9NbzLHOC
	 34eSmQtnpHTuBTF41zOPXKmVHygid1XNmnDODvmIw9ZXOVTedxLRNryxfht2OVDfLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848468;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
	b=4wfSFr9GpYwREGOVU0WbiGVt4/DxLHYFWRl22pNJQSxoD1IoJWZOCPFULjXh12QNJyz/
	 MVX9wprJAPoSC0UPLDykfNSDcInr8YI1fhM3BIe8YOR2/hsWlf7qVFNhExGxnB+wGOqmc
	 sypBL89w91AFBrxzgRrLbEZeSLJGqNxcoAt+2S1bcBNp8LkRb3+68teNe1srGKh55wpub
	 QdFm0uaz7qKWAWb/Q5Rr+skacgVnx1rr7CzI46Hvw38UXbb5C/FLZpg/2c9xB9aBMr4G5
	 xn+5YFHWH1fNrSxZCAwhp6etxAGkSbdE/p6XlrpZtLrZkNhcZSU3m4wZ8j7vWycdrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dnpV97sz;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CBA606A6A1
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 20:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CBA606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dnpV97sz
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-387486ad5abso2738838eec.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848467; x=1797453267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
        b=k2geeq4hx2CQkivsSt50v9h7RY8bm/La700qOQUrEOnRED9bV+hBCWezCF3lzIsPhw
         AhTxnwuyuIWnQD2dUIM94XqUWVkNFAhopFGAava3606on5vPqiX+7mELP2FafUTg0koy
         kcrLJPlwZJ1/88TmzbjpZbmZW7BfEU9WJUUj5RwWRPcLTmudldeT+XVX6alyNg2AefUf
         U9PTeqY7SyoI4AzmSf+l1NC7PohneDCZEKYR2IT7q/ywDskmKchHVvVv2Cq6b5RUrp7h
         H7bbzcN5rqgEwFe5KxYy4Rie0Nmbk/rNTvcQSS14L3GbFMQFzqcd79cZMFoX6HGNteKJ
         Mu+w==
X-Forwarded-Encrypted: i=1; AL+hErHVx/sSM3+YSryVmvNoyCfUwITVVicyAWk0eEq+NxP/1NINCwDxtBzVXsBfoGdhJyRJLDVsMGk=@lists.linux.dev
X-Gm-Message-State: AB4q+uG/gKNSs0nyASLLnYBZpFDfbeOWdpv1yKk6ARxMunotTitBV9zn
	RWaRGuREB1/8RDZSamvqhgobAHJtTCCgaGmXg5+APHaYIGa/TZhib/fLP65nrOhW/G5eJ5MUAap
	D7P/7uqkDvx6RPsdCgeyTBV3RnfRIMgQVyOlT81piTLtsDiXPXWcIHpwOPFnuC/8X4lPR3F2moa
	5fxUB8mISqToAqs8/z9jg07SBHk67pUgih47ZVI8vtlDtsPCeaWBVb7+CAHaWM1FPotLH3Ytj5j
	SZAnyn7Lk8uH8e3
X-Gm-Gg: AZFdTZcRWvtCtOCAVAxgOD5Bxhv6LyWIYCkI5ukNJs6pTgweGPg0AyRYISg5eGkyUWh
	kd73QNWNHiVjBGexy8RQaUYuV19HxCrrZvCb6xptwMh5g5aCdpXDdpUnR79d5QS/uRvksew/C8f
	RALieZFMrdWvHWNfwBasG32wHddazwtsGD91TlcaX1m96DN/2D+UNR/2v3gMJyuvpQpf/d19HIm
	aHimLvkwFFNP4iAU0EQuSx5NL8hPMkkn8s/z1BYlaaGAWYgPrGVGB9O9xNnevS4ExzJXQQ9N1t3
	0aTpoYRDUW6tNKnTpJ4lMrTEhOuZOIN9jFyW4/4W6f0qxgrs9ym3axrWt9zLzLBx9d2Lme4gf3t
	pS7SFQh6c0JD72ayMPcrvFPyz1ih/Tb4Gorigss4aW2of7GLKcx06O3Dkq1/+zIKa
X-Received: by 2002:a05:7300:7a96:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389bc58b953mr3209552eec.14.1796848467014;
        Wed, 09 Dec 2026 12:34:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389bee43f71sm557573eec.5.2026.12.09.12.34.26
        for <bridge@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53661e036a2so24393521cf.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848465; x=1797453265; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
        b=dnpV97sz3PSBpoMRquWwWHhwxBPatiCUZ481ctnG6mdYo+c7FStOvXTxBA4m6KycTS
         mKfMFdvNpH3+mZryJDGBwuHmeH3UopxogvQZ23sm7OdQtPM/SI3epKBzNYcjEbKcb4yb
         Xho/UEyicu4iyajKtapcSIHdgYVAFuGT2ken4=
X-Forwarded-Encrypted: i=1; AL+hErGejpTgkV1XEbbTG6Vc3oOzsBd9vCPPrJ6uoahoqowlrrYAB/6NEVv6N+eoL4HWAAf1cLvVQIg=@lists.linux.dev
X-Received: by 2002:a05:622a:348:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55e7da697aemr62116161cf.62.1796848465340;
        Wed, 09 Dec 2026 12:34:25 -0800 (PST)
X-Received: by 2002:a05:622a:348:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55e7da697aemr62115681cf.62.1796848464805;
        Wed, 09 Dec 2026 12:34:24 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:24 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	conor+dt@kernel.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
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
	rafal@milecki.pl,
	razor@blackwall.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 1/8] dt-bindings: net: describe the Northstar flow accelerator
Date: Wed,  9 Dec 2026 12:34:04 -0800
Message-ID: <20261209203411.1103378-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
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
index 56212dbc9a0d0..dce9a88f4aef4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5669,6 +5669,8 @@ R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/brcm,amac.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 F:	drivers/net/ethernet/broadcom/bgmac*
 F:	drivers/net/ethernet/broadcom/unimac.h
 
