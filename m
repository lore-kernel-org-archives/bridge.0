Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863355;
	b=R/vIk5MZ++5a0b0zez7V3btJM0BlsBdkPhU8LlChwYWCvjj70IHH15jIWdWSiTQ5/gK4
	 f4ezkTnsPZz7ffx/ZWRcyIK4xa5Us8dmsRRyjZKu+G/HCiAYmcJTgTbBGcwL92R9rOJBa
	 5DiWAH67bTEr8GsxVb7EeWV4w+nxmEIrzeUHUWD4epMo6xIV1FBdiIlp/hT3WcV26wjsM
	 PAm8UIUz9FII8xLjSq7hc8O08epIyMxYglf+RImv5M5CCx25HyI3VWWXHgP6O0C898I5z
	 XXqZNGWV9I9HtDN4PAXxJQb9uuCt0onfgsqC8cLcuc3fa+zgpWBEFgmlGJXr4V41LjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2BxkLMTv/XjyWMekQ1slX2M7flcFF7EVQWNA54Rtm94=;
	b=Djv4T57HcUd7uRPX/FTO8bBWj7odEfT9MNgJEYNPjRSNUcxtlE9G4Aec0NxQc3HzUy/M
	 lfmmHdtbNPU5wjMR+paKaofBJd1XmpT4V7UmstsvUM6wjgWNyd5eFLZWNJ2karSSOmrIc
	 V55uX17MPjQHuBLkgQ4mOreihlMEHDve3CsQR+DpDSUvIg9NpiKmepFpT9xylLE3ppiI7
	 7/d8IK5tl68XkVLQkbq1pUKiTDdWB9CBJ5fOJ0AcCarBJbJScXtw0EvhJ3ddV2XCCupDB
	 gqOWDiB+XHdiJTXO1pBCIhsHPWP7Q5CsBrA9pGV/dD7kQv7NAEs05dNGJ5fgn1LvtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpCeJJPB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2D7606A31D
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 00:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpCeJJPB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so3078231eec.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 16:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863354; x=1797468154; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2BxkLMTv/XjyWMekQ1slX2M7flcFF7EVQWNA54Rtm94=;
        b=EpCeJJPBKPPh1wrWAvolI2P5AIQ4VvSjy5BJt5o/+/aWeifnna6FZrbpe71znOKCsl
         E1YaXquirhta7PvOGUDdrkTKDHrX969S6x+NShjSJvKMEdqQmFrT/GnjXhZqpVaWyQ7j
         nRgZTcHIvv768uoE7p5KDvKrK7VSv0Y9LMIvXBoo3Olq0ywcXjnHqzEIXIoeJ/XtWDjJ
         CzaLYq6iAS3CEUFD7WvCm9L7kCIpygKnt0zZK/nFomTSLSETp1O7tnbzQd1doxf5Q7Xy
         8V7pPqKX32pb4rf5lO4M7zi+sJU4EdAHEqTV68ieHpI/s7UCbU/WtZUSLJaduEkjjZ/R
         aUsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863354; x=1797468154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2BxkLMTv/XjyWMekQ1slX2M7flcFF7EVQWNA54Rtm94=;
        b=KJTIZXEJDZwiCmyENBWikbowTEmVp8Tn9KwuFJccaUuwTj5cBBoJDrbhBxVZgALwdk
         /B+Jg1g6ruqNJ9JHlo5jVbk6KHEym/XQ0MkidRmUCkdWb64YD+JUj3gtBOd1JH4NG3wX
         EenDfxhpVYJrfECW0xcKp+kQp8KDC4fbMs1f/sMYSZLj2knubBhIbJnIVp5ouxkdnlyj
         wJPr5exXZu0odjX5WhiiQmFEXDCQCrp1604G0tHOTL+nfINtwB5B2ujTTo04XWLAn2/B
         5xq8a72k6jVugbAMaao3MOaojrUtuJvF7aMwSQetLFxZUDhr9sP/OFixTgkMeMFCc8zs
         sHIw==
X-Forwarded-Encrypted: i=1; AL+hErENy924HX1QlQv0fLePj0/3XbiBVh2y6/4cn+UjCep50/qQEv4Kxy5mbUoEZIIPcMg7WN29GlQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIhOEE2dEf4XAWME5NpSyrbJtySvvU/QVXsLe0O+TcExK88owH
	QiqzgFb+TDiBN5eiWY3fDhDID1PP+9G809UpSSZPcFXsQ+TW2pctOlwK
X-Gm-Gg: AZFdTZd/wwn4f4vuQRs2TW2OgOEmkZnaPQo0wGnGKXhlx9zZ5RkueX1mOGKFMN8SihT
	atPziv39zwgWRtKit6Zl+tsfU0nrhGNDaaL+HjGkBAT2KOLc8NFHxX/lT1ts00pwxT8iJjjignA
	eTO2ch1ShvLPHgHzUY89RQDfU8R6cbxxRye94pnWLHRexFJz/0kJqeMSUAcsafdbY8UZuuHmhxn
	NvnGYohgZqs9oZYslEg9Ybp/E61eSSufhcBRqTnx5T2JAK4Pit7JeY8o8o4mCgG8BWggHwQKTfY
	6ZAuKpYkw3GiS1OAUKnT17+KXRS175ip82Ul73vN34Uz27Q7dXoNAIdBtKO49Q+GcxfUsHwMqi7
	WguKzQMw1McsmZQkYRqC2wtVM/3fTax4VwTZNjw1z6Hx3gnrv/+Vl3Aymfm9WAXLAVTWODXnZbZ
	rTRzaIFMkwWfDqtFsMkZkJ9Y9RlBUzeGQMqU73ri9g7y2/chSbFalVXKv1CPYTWHT83EJmRpW4q
	nJFNfDOPuy6BGi6OBLpxRycBS3r5xlxLYB1q8Fyi6swcS1p864Lqyp+fThBSwRe74XOCdS9EUvB
	n6S4PAZpMzZcaVQdOLpvkjw7KUG8ccueA8wUHyygsio8TWQubfri43FOWEh0ejIROywYqH5HotU
	sIRG3u0KBUGMHoSAEpJBeAbfQDBGMaFfUAcI9vejKeR2COw==
X-Received: by 2002:a05:693c:69dc:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-389bc548511mr4351613eec.12.1796863354279;
        Wed, 09 Dec 2026 16:42:34 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:938c:785e:de19:4304])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm13741808eec.9.2026.12.09.16.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:42:33 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v3 2/2] bridge: fdb: do not truncate the brport ifindex on flush
Date: Wed,  9 Dec 2026 16:42:30 -0800
Message-ID: <20261210004230.600248-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
References: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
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
it whenever brport is given.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
v3: the check for a value above INT_MAX is now in patch 1.
v2: keep the declarations in reverse xmas tree order (Nikolay).

Tested in a new netns per row, with one static entry on each of pa and
pb, then "bridge fdb flush dev br0 brport pa static". Entries left:

  ifindex of pa   before          after
  32767           pb              pb
  32768           none            pb
  65536           pa pb (error)   pb
  65636           pa              pb
  2147483647      none            pb

 bridge/fdb.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/bridge/fdb.c b/bridge/fdb.c
index 05f093b5..b6019c5d 100644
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

