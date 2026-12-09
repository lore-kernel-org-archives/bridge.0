Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778026;
	b=ZQXetD3Upoe6JaIDTjmVXpNMAPB2pVs32Miv08XuBKVNl6kTO4pJNkF3KC/51Rw5TFa7
	 cjEt8fLAsFcLj0f6sFfpttboxwkgXpbzcoyTVGjQsqXZ8MVW06I65sDv1EjRl+3dEJu6y
	 zZyhSiatHB5iGt3GH0SEHirn6yAliLqgNex1zC4cdOthXbzkC/g0Unk6zTPYrRoQnx+cN
	 F4NxemtNFvnzssJVg5a9RTlyqG+8mKBSMj4jGqCm73E2uIm64pSPqw3BdGkN0SfHieaba
	 OuRMVFzwka3QHS7tBT1VCKAYjx9nILFgwIhzFruZYTqEpvxNt31qlKA/LObpRiIpqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z92n30ufiyUzk1caSnW200a+mui7LLqoWOVauvSTEGg=;
	b=fHvR0ZtFtyHpcEF6PpHEeo1WVJ0emtpvvSpTGBWghgEGyksvLEqtUxJ9q7sRrrY9ZuT7
	 CN1WUrWY1Dh6QZEkOWJ/bWbRcLQ460i98yLHXpswevhdFH3Ea6VzQQjAe6QyjKlojVr5I
	 fH6C8FtexmzUluBa6An+7ois2+J5afey/yJJmGF7lQvyWW2KObKaE7YyL5TH9yfi24cEH
	 0stLrxBkpfvHTwAMuHSKbbok64/RV/bMx9IrGh1AzJIkcL8dg2BOx5p4kja/8cc7nCnmz
	 pbjZ8ssZk/kJKbPm222bZf2UkESU1L2eIXVXBpnNGyVwjv5lJCbnJFwMzF4xRoGdXgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxoQ892P;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE011606A68C
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 01:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE011606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxoQ892P
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso512735eec.0
        for <bridge@lists.linux.dev>; Tue, 08 Dec 2026 17:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778025; x=1797382825; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z92n30ufiyUzk1caSnW200a+mui7LLqoWOVauvSTEGg=;
        b=fxoQ892Pq9XEyK6/K0bR0kGWTZhxJHvpAQEsEV76ZhAz1fU/jBAAiD6Hy8+0sz1f28
         MtDl8s4fizKXpA2/nk2Ay6obCs7a3C7G1tdMKp9wGiULOPv6TusDUdW43GY5knv0lgnQ
         rkxfUjWSwEfQxSe9OUDjx8iCy/1o+0Zz8WPW6fVbZT/63jSOx1jJazwwBE6exIj6C8ly
         vOFYqce2Tr1SMK/3VUskmi/6p/eHf9XKuOid97619JUX99e7VSBLI0D/eE8mzhN6CS6b
         ViHjybagwUFGpDb/8ZhnSkl/HTMi2tFAgWQF80VJjr7X9OuU5zvIzI14dx5pM3PDM3On
         l8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778025; x=1797382825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z92n30ufiyUzk1caSnW200a+mui7LLqoWOVauvSTEGg=;
        b=p3+0GJmFU/UAjzy7aj56jJzuoAfl+Hzm+xawTDviSp0TTA3KPcwJDdic8R6+4hSVOm
         rM+nwk23CryzNj3TGlKDUYsB6hOVuTSupzakJo6gWTqFFfoGxJ5qXf8qQ92aO2MzlBaN
         APkD/MRjEnXkq39siLWRTTcHlS9DMH2WAQXgFfMmlcT1oXJOi14NWpKXO/i5BUxIEYjU
         xSHQUrQpEqEIOfs8nFNPyaQmrUjxry+U7bQJrnSo3KtAQHW4ko1Oy38xG2uCgWXP04oK
         yr3N4jOBVKWpoy5hYuHp80xcwhwt7HqHyhAHSxnkOvIb1DS6H25nw6307YrZSObnkZYU
         D7yg==
X-Forwarded-Encrypted: i=1; AL+hErFFr0BAx66TXiYNLw7l6oBWaqkCNrSxbM0iYj6dfwhjwfAEQHe3nZhjsVuKPxzVmZrqrJA2sKQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uG9dJi2u22F5MSrUNTbk/rGpYlKXiMKtOT4Iuqhb3QbZJEUvMfi
	3lYmWlSpIwwZUYZ3ia0k+QRUWEEkYnIU7cAGoT6sdEQM+4LOFiDU0Wsu
X-Gm-Gg: AZFdTZd60hzAc7pSQ4HcC1rORgOL1hUz0QqF+oG/EgDw+BokE3GI17CyNIZe+Ljb73n
	rzFg/jowz70RiEpoDdZMRIMZbFZiGw29Bj2WHUqxVtkcxysNWqVIFVBIGuPrD/vRHEhh7CoWhgH
	tsf+6rHzcokdfSUIIW/Ohwe/WnI7JG0YZC9u7YdQ4fxjQtHLVmZlHj+OXCmhpPsqbUR42wNmKuG
	gOPTQpBAyMwmFO9j0x793Vv5cmVKnCl6DzY6v7wL2OsIPZ5VKEiVcyeJ2dlhHcyn6zH0WQz3syo
	w80lL7zZGYVu03XUyqB61Chk2yynr5K0kf03OzA4DaBYkfAAnS3Hqb7FyPbUWY3ZavWuCYoUvC2
	37g2H+yJloCLmLm2gqXL09/JJlrDX0fvgjdimQeiXFhy9UMm88/XDTAY29zSnSLLWo7/Eh8BL3y
	SZ/0TwhqHKmbX+vNY7NXg1X7SVw0Ho8sH5mI9uGvt3/HGJLJXOGYLAk1fldB3KBhex4XgGvhW4D
	cSsTqw6Sye8dW9O3Y+pbal3qcW8Yo0lTzVBqqoi7h0zp6Z72nefKQcxQqGdZUzdGHcXh6pxLFQj
	cwjusDAZ4ZXnWsJTkHdjuqk+aRSXnzYoN3VJDzX4SogJkYpX4qa2ZUVPh3of/0u0V2xKa1Deyzn
	MTCIGbgb3l1lE9aFjn5uMJ48vfNd2X4VOJa84E4uKEgs0jA==
X-Received: by 2002:a05:693c:88d1:20b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-389bc5c9809mr1005010eec.32.1796778024911;
        Tue, 08 Dec 2026 17:00:24 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm2108314eec.2.2026.12.08.17.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:24 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next] bridge: fdb: do not truncate the brport ifindex on flush
Date: Tue,  8 Dec 2026 17:00:23 -0800
Message-ID: <20261209010023.629652-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

bridge fdb flush keeps the brport ifindex in a short, so an ifindex
above 32767 is not sent correctly. The kernel hands out ifindexes in
increasing order, so a host that creates many interfaces gets there.
With 32768

  # ip link add br0 type bridge
  # ip link add pa index 32768 master br0 type dummy
  # ip link add pb index 100 master br0 type dummy
  # bridge fdb add 02:00:00:00:00:0b dev pb master static
  # bridge fdb flush dev br0 brport pa static

leaves the port out of the request and flushes every port, including
pb; with 65636 it flushes pb instead of pa.

Keep the ifindex unsigned, as ll_name_to_index() returns it, and send
it whenever brport is given. Reject a value above INT_MAX, which only
an "ifN" name can produce.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Tested in a new netns per row, with one static entry on each of pa and
pb, then "bridge fdb flush dev br0 brport pa static". Entries left:

  ifindex of pa   before          after
  32767           pb              pb
  32768           none            pb
  65536           pa pb (error)   pb
  65636           pa              pb
  2147483647      none            pb

"brport if4294967295" flushed every port before and is refused now.

 bridge/fdb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/bridge/fdb.c b/bridge/fdb.c
index 05f093b5..70fc9a57 100644
--- a/bridge/fdb.c
+++ b/bridge/fdb.c
@@ -758,7 +758,8 @@ static int fdb_flush(int argc, char **argv)
 	};
 	unsigned short ndm_state_mask = 0;
 	unsigned short ndm_flags_mask = 0;
-	short vid = -1, brport_ifidx = -1;
+	unsigned int brport_ifidx = 0;
+	short vid = -1;
 	char *d = NULL, *brport = NULL;
 	unsigned short ndm_flags = 0;
 	unsigned short ndm_state = 0;
@@ -894,7 +895,7 @@ static int fdb_flush(int argc, char **argv)
 
 	if (brport) {
 		brport_ifidx = ll_name_to_index(brport);
-		if (brport_ifidx == 0) {
+		if (brport_ifidx == 0 || brport_ifidx > INT_MAX) {
 			fprintf(stderr, "Cannot find bridge port device \"%s\"\n",
 				brport);
 			return -1;
@@ -912,7 +913,7 @@ static int fdb_flush(int argc, char **argv)
 
 	req.ndm.ndm_flags = ndm_flags;
 	req.ndm.ndm_state = ndm_state;
-	if (brport_ifidx > -1)
+	if (brport)
 		addattr32(&req.n, sizeof(req), NDA_IFINDEX, brport_ifidx);
 	if (vid > -1)
 		addattr16(&req.n, sizeof(req), NDA_VLAN, vid);
-- 
2.56.0

