Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840962;
	b=M8+x5JxRbDtS9j2+AMzPjospsN3NRnnpx/7UPtV1+eM0HhAfCevYqEuLLCiXOjZ2GGxU
	 kIXQ9hc7kEBWAaMXx7C6qW+sJZswuBOVrvSd6AHHhIek5tyRIP3Ch9WlddVy4cQqrcMp7
	 tt78O55OD45h1gS042y6KGAYTZTg1yqeKy1sGNbnKElqZ+dqFkqwaqHrHvy+y/VQvuzLI
	 AU2mvbepNoHRXZL0gTRlLzn9kX5tJ8KFjzvXG+8kAJPZ+CUGTCxuNaid1rCSgOYdU2ZpK
	 bCp/qD49nWeFn+ycS3gLGiTlEvhvRSdDZy47gJMjIWgXtXN6SfuvPnR3s5Sg5ZyJPIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FKF5EJt6ezJdrNKlaRQ2FkxvPGidd5BRXlBtlUF186E=;
	b=Qek8YbMT/JNshSV/GETme+DbiAJhBls8S5HFsqSTz54EF6a0BH+cHHKAWvFu5YUM/QwL
	 na2RcNHe5tAEwe+FsD4EVvhEBBnE+xK5VynUQw5rGDm3nRmmz3wVp6XjITFbtKcoCRAlt
	 u/4Vxe1kBZnv23S4+UQM7dnUtsfKpP+KB7kIzlTaW0gOhQtWWDf5RGowtsHQI0mN/x1ZT
	 VDgoGNyKgQlYXAYTEF0jAHYIckr28ZuS5dP8IHbsYtt7i2ls5rx7aLw5ax6AF5CrQR1mj
	 SKqG3n6vekCv5my7BWyr24+H+AJ26TpSEaNn3AV5DU0/mspdTr5S2VrB6MCGgFX/Qqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKnZN8rQ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81788606A31D
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 18:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81788606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKnZN8rQ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so1931829eec.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 10:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840962; x=1797445762; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKF5EJt6ezJdrNKlaRQ2FkxvPGidd5BRXlBtlUF186E=;
        b=OKnZN8rQhO++JaoCdXeMbIF79iQ1/664dQoN0R/CI0f29rnc5i0sh7v3Wr3602NyvM
         qAV7NkWkekO+UQku1ZDZssMiW7od7F/Uw3t/FdNuYI1/sIMzPKXprCT890FmQ1yG0fJ1
         K8aFt0aQSqCCL6uAuPduV6xxmLv7v/WP+X3nTcXkrpNRRzGLWxP35gT2CnFGi7IhCq/o
         9Fnh8RMUrrn32/hFYdOpl0bheyU++dZXKPrB9txgh5ifCLpMykdbfP0nBAmahwUWW7gB
         111gnRjJmjT0dpeRlB841jZRXRJFNbdfAOmRUtJP/oI+n7TTexWuKYSJdBOJmwzhd3n8
         1owg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840962; x=1797445762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKF5EJt6ezJdrNKlaRQ2FkxvPGidd5BRXlBtlUF186E=;
        b=x/orDHOme2KquF3/EvuHpefNY00YprdrF6GQ1j0ToPJc9NoTijD1wfIQmXL1nSf53Y
         Lksx1GxGolCWx+ZnkeyEksxdexiciJRsPZiDbVnxc8kAmeS2yLOMb0sSGQBLUH5wEYgI
         OP2MDFp6O2f6F8zR+RIj54qA6FcOqOZCOfVzqpoTRTsza02nLejW9w2Cyow+NmAFrAc+
         QvqK0AcfiXHwfm0+lntNu58NYF8L4LMVN5uajlBlGvXP1TZCK4m+6NxL8tj8XNlxuRQK
         QhgxBblV3bcWcWJrOOr8umr4589KCa92RI/LLx5pu/7e64iLg4HJE/jfE/rkKzuVHBPN
         ZwKA==
X-Forwarded-Encrypted: i=1; AL+hErG0Teaezbib1wubYOFr7h2eP+MlwM+Y7CVEulC2J/qUqffVW/S4bkzvjRvY6ZVjmt0tz1cVC9s=@lists.linux.dev
X-Gm-Message-State: AB4q+uEcWC4ooW4HO9YSn+g8TKISB/nFANuZjoTc2EuBPAo5XC77ZsJ3
	FLLzy76kS0fTfz4a5tUDpenaAZ500PNajpn7IAAMbKQOAmLg5c6jN+gU
X-Gm-Gg: AZFdTZdP5PQJnJz7By6zaSIXmdgpmlp9NAahw6XbbOb4Th21SdW/kjyzLweKfgoiel9
	OgAnmafhlCUkFDz45nfco1OB1TD+99sQhIzA0oTYpEeeBs9Q2bT98W6tE65tvUv/7012fWDeUqg
	fLOLVRVx8Alt3Uy9JecowZw8WuMs0VAOYRvoIigjctJKsXtBKOLvVexJpI6xK6AGYCxn01hZ/Bz
	9T4cS/yI9bgxAli5CJiW1E/74nPXEJlZEhIjHtRnI3z52DxvEOZQStklOkVSxrJomnbxaIJa/Hq
	fAmSo7YAoPe4czHkVj/s4BIw4PeMmimsKxTEJKGPQTdnbwCaBOzcfys8dk5y46Pkb9PbcDasPgy
	ySXP3Udi1eyxW7aB09AgaFko3H+mMPJk9T71/euLGFjfbjNJvIzTkw946LJmS/FCSks3fY3vF1s
	N2VXzkN/N2aTCAA5BBWLOR6Mnt/b6a1nIxpxyVafthFRZxOg36m+sXax7AFPTK7ytsLp8SqqvT1
	2xB2wnc6paa24Ca4mDzT1z2lAM3QrzgIgajZkv3cgDveEKA3aHxBl4G8ukvoZA5VpzxpM3gK9sp
	KbNMGoRdZdZEzjfMzrTKjtk+j7+xXJoPCjsdRx637k5qmoDps7jtJDDYy0FziNDZF2gogK3IVqp
	1j1BAg0iDf/pIqJ6a8uJi/UEKv0cqSd+WlUvobll5NTlL2Q==
X-Received: by 2002:a05:7300:5610:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389bc4075a5mr3170333eec.38.1796840961407;
        Wed, 09 Dec 2026 10:29:21 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm9480738eec.8.2026.12.09.10.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:29:20 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v2] bridge: fdb: do not truncate the brport ifindex on flush
Date: Wed,  9 Dec 2026 10:29:19 -0800
Message-ID: <20261209182919.3045778-1-dave.seddon.ca@gmail.com>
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
With pa at ifindex 32768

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
v2: keep the declarations in reverse xmas tree order. Thank you,
    Nikolay, for the review.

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
index 05f093b5..ef8f1535 100644
--- a/bridge/fdb.c
+++ b/bridge/fdb.c
@@ -758,8 +758,8 @@ static int fdb_flush(int argc, char **argv)
 	};
 	unsigned short ndm_state_mask = 0;
 	unsigned short ndm_flags_mask = 0;
-	short vid = -1, brport_ifidx = -1;
 	char *d = NULL, *brport = NULL;
+	unsigned int brport_ifidx = 0;
 	unsigned short ndm_flags = 0;
 	unsigned short ndm_state = 0;
 	unsigned long src_vni = ~0;
@@ -767,6 +767,7 @@ static int fdb_flush(int argc, char **argv)
 	unsigned long port = 0;
 	inet_prefix dst;
 	int dst_ok = 0;
+	short vid = -1;
 	__u32 nhid = 0;
 	char *endptr;
 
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

