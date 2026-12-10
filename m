Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863354;
	b=4iVhpxaFYTlT0gbPWqvkgvLQ58mgeMQK/dI9Zlz9d51AZdVaXqGJ1ffZEzOm1MXL1voj
	 AnqTDVr2L7kaRG7FEqL5KQla4ncibcyh9QevAxhHh2wAVBw6K9w2viOjTdQrWdp9vxgQL
	 Y65NTYL+b8kGLQhrEK4hvlC3IsKh1gkfqi3EMsJCaCd1lQ6nu25Y/uBZFoybxIAgculi4
	 bylPnfW33M3ljDbrQQH0ue2bk737pdE2fQHG8xFov8BbnItQMdwjkGBAmHitJEuX2tnUw
	 Miiuzea+HtrXv7WHXF/Qnt6srLUxkpo9ZfKYD2wy91W58KXeZgod3m0+7r6ZkhXutTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llpPIarkhThJgjcxARA2Y3Uzz8J4NmHKgxoQIRQtvKY=;
	b=PWN0TvjjWVvoJoL0ifS8SpILxi0NT11TJns+/IByZ9EwEDrs6RA0eLfwK9T8lr2MNjgZ
	 9cXFntmUzt8vU7Ni3Z1PIQTPzQ4VbwlWsF63sgzDH+NAmKYFD1aYLNOQYQAE2NQKwQe4X
	 M8oiF+3K2+nTKTAC6ohoUHIR1mczOmEsDgGJ1oNw1Qno168faZ/e89EUvl2+VUTDEIpzt
	 YBOtyGFLbHhRQmULhIqBfFtibdawYW/SUjj3od1cpiGpRFA7+ELt1XQBV3UlNoEwghmXS
	 qTyVqiL8DiSiNnB3bYsXx5hX1XCtAhgN6W6eyVuhoZNxIIOPuinzDR5rKN+yPYA3AGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxYnnC+J;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CB9606A329
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 00:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CB9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxYnnC+J
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so3154759eec.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 16:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863353; x=1797468153; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llpPIarkhThJgjcxARA2Y3Uzz8J4NmHKgxoQIRQtvKY=;
        b=TxYnnC+JtpKIRWqP98HEPGLpHzic1ggAcmQYRrSzewIhJw3tFsk/4TIdNU8gcmL7jy
         k2KczzZ6PIUlSTig/yK908GY2EmUJUcun0AmGfigen5pnihXb4ETYvX3TCcYNmafI+mr
         RUQVoFfp1s3xVl4ZsbYjm21LbBaaW0NOCKdxyaM4djrznZ4u/bv6DQcCsNmSGSlhl0Xv
         cGWyD3kghsN3LY3lagK8KimV0WGBFZLnHfQlU+KmKn+RbOTBSpig9h09jXKN9UHA/41v
         37ipno8SwaHijw/BMOioMsxrBb5QjClJQ+Cv0Fc6bpektp/pN5FWUSQfug2c2AhmF2Hl
         zv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863353; x=1797468153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llpPIarkhThJgjcxARA2Y3Uzz8J4NmHKgxoQIRQtvKY=;
        b=FD0OrUgS7xar2Df8+1ySuKW2wXNEagVADnQXPkXAZV25jH3hJvMwelIbMcjxB0VkDt
         po9ExlrMNqsIzKw+pHncDrjoxozmpFGJK2/v2GwwMl1Y3Z2ESj5aDTHnfoR4scXnhpKq
         a8JYaSxu1blY1w1Ciz9ZMksHKZVVfhH7XJ37WYachC5pgeWNBBLdtpiTcbxWsqpSXSuR
         1fXwB0J5u9NV8xIniaRVwW2DohnBmMgIiHczjj7t0ZxmzwL8uy0CE8ohNvXI00BURqyW
         4gE0JO6jmRNW/I4Zfd+ZxuWiTF39CG9FvY4OqEAjnMCueEc/VCNBwlMJl7d77nIvW46/
         PSLg==
X-Forwarded-Encrypted: i=1; AL+hErEROSut915/ZAj4Z33p5h8+rWLOSzPWHli0QGu6PP719pfpxf/2H9kOO47Mn41sbgqjBorEh5E=@lists.linux.dev
X-Gm-Message-State: AB4q+uGqRs5s72WzDDzr93mLXe8kCc49yH6OVNV7oxLgvtbXrwi+CN3m
	Y0vR5Xcn4vHe/ovk1Gdi7I4TeOUzeSHdoCGuY3jaUIZZ30E/voYCJIv7wjDWOA==
X-Gm-Gg: AZFdTZfN6hUf+BgR890GO3LTbWQmaM965rgVJXVCkZAXtM+yitnjnUEkw+ilfhj52+D
	f24gpKn7Vg603GKT9iCDj/stIyZGCqWuiSKHjsqwjquTOYw3Fk9bnftm8XTDrFpD7+ZonFZ5tLq
	YYjVWAAk1a8HzhxL0DwyMLn7ykkRNPJuJHDhgwE6VzDSrg1znLxdmv8pVM44PsCc4q8Y0nDGpqQ
	B6LNcxqq1+q3Br6ABi9PlJgExAR8fiM9GbtaewmJqUoVooRxvkqg6OxEfwzUpwRt//3flzm48fg
	5f74bk6KDOPgv2lMlvOHq4ZkI52/2+cFqc9FdF7yc0xEBHPsaSIiSa2ZNaIbuH5bJKT3YPCKvU3
	6efRvk+Fk484M8yHuWuaPS6UC2j98TtUxBPizkStEZQNqVE+GLtvt0fBqIUk/5caVY0BZr7Dxse
	sgmrAnn30nIZKkEuB/r6GtIVebsLWNBHWj6LhbuWrNXcBksROIyxx7Z326k2D8U5Lre2InJRfCB
	EtM5YlEv2sKNJR8hmG8u3qx1fCeVdEEJiqvg0T7elu8lWXhXDtkiIo3L9hB8fJRESbfTU+h8929
	Zxjfvfq89Ia/WgmEJsRYMbSbwWnS43rS4DB2d7nvhCMn7UwDyj4RzLvIEk8iDSMxTXMP6UpjohL
	6oOrM7/mVy45vYhVT0QqIL7XGE+JHdDRJ0S6yYA3maZ7E4Q==
X-Received: by 2002:a05:7300:f80a:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389bc5926e4mr4335299eec.38.1796863352803;
        Wed, 09 Dec 2026 16:42:32 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:938c:785e:de19:4304])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm13741808eec.9.2026.12.09.16.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:42:32 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v3 1/2] ll_map: parse "ifN" interface indices strictly
Date: Wed,  9 Dec 2026 16:42:29 -0800
Message-ID: <20261210004230.600248-2-dave.seddon.ca@gmail.com>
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

When no interface has the given name, ll_name_to_index() reads it as
"ifN", an interface index, with sscanf("if%u"). That stops at the first
character that is not part of a number and does not check the range, so
with an interface at index 5

  # ip link set dev if5x up
  # ip link set dev if4294967301 up
  # ip link set dev if-4294967291 up

each brings up that interface, and a value above INT_MAX, which no
interface can have, is returned to the caller.

Parse the number with strtoul() and accept only decimal digits to the
end of the name, with a value up to INT_MAX.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Tested with a table of 29 names: 14 failures on x86-64 and 15 on
32-bit x86 before; none after. "if5", "if005" and "if2147483647" are
read as before.

A name that is not all digits after "if" was taken as an interface
index before and is "not found" now, in every caller of
ll_name_to_index(). A real interface with such a name is not affected:
it is looked up by name first.

 lib/ll_map.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/lib/ll_map.c b/lib/ll_map.c
index 21dd1249..cd7d3a78 100644
--- a/lib/ll_map.c
+++ b/lib/ll_map.c
@@ -9,6 +9,8 @@
 #include <stdlib.h>
 #include <unistd.h>
 #include <fcntl.h>
+#include <errno.h>
+#include <limits.h>
 #include <sys/socket.h>
 #include <netinet/in.h>
 #include <string.h>
@@ -254,11 +256,17 @@ const char *ll_idx_n2a(unsigned int idx)
 
 static unsigned int ll_idx_a2n(const char *name)
 {
-	unsigned int idx;
+	unsigned long idx;
+	char *end;
 
-	if (sscanf(name, "if%u", &idx) != 1)
+	if (strncmp(name, "if", 2) != 0 || name[2] < '0' || name[2] > '9')
 		return 0;
-	return idx;
+
+	errno = 0;
+	idx = strtoul(name + 2, &end, 10);
+	if (errno || *end || idx > INT_MAX)
+		return 0;
+	return (unsigned int)idx;
 }
 
 static int ll_link_get(const char *name, int index)
-- 
2.56.0

