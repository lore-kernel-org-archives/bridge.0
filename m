Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863354;
	b=gWIvzqtYMbx/2I3oexVoiaqd1g7vCBgOPhttjEpNdQ76WiELXnTtTUJ/XX4Ks0OPsnvR
	 7ta4ZBHRNx2f9EBkFiTFmhBQsvcSsDiscG1NqK5nL/MZuo0wa6ehuMz9e5PRT/OFZvdBU
	 ciMuhwP1YG6j5LWZaqcJt6ts1OfPh8WnNJxj9iMZbvR2DBnJvbtS3732TlNxkMUxyNfZH
	 stc4AJKVfcLnFWflw92lnnkty0DgV+x8DoPXcJ2R52j564en3K0u/lsIV90Dvz/7tq+qq
	 MVb68YpH1y6OeD+LKXkIg3CQzph3C17riqhNNloH4EZFk60t5UZ/CCnqUcreZdcjPHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I5quzatOQq2ICSMxvyfrS5ebPNuXNKDEnc6QpwSGXkc=;
	b=MvLSW+3s/5rQTspiZKqtMCCMoDlxGhYQUhi6dlYPVUXpcaAy2Kdp2vAmyrlmrsbSr8sb
	 1ZYigUnFB0xUm1qbKzUFxoW2e5ayeyNgvVAxmlWbpxb8JWtHqGa+0Tz6CiKJ47JBJsTlt
	 Zh6Xt2DtTNOkFzGqvzR2wQ8WeafZdD0OK9fX04ZMS3QwKAkC7Rk9ArJtLO6tTSFgN/31z
	 4Wc0CEx63o97Ox/9V3SlV5Xi7NGTMaUvMsz973rUR1h/Kz7gRbvI71/ejOT5mDK9iZEDV
	 3lMgd/yjTOwBylsVWDbmnigW4Q+aOi3qr4byJ2k6UgTr+kZDL0p1bTki1PcFh0yS4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4mxli0t;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34F7606A31D
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 00:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4mxli0t
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38747f42472so2494466eec.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 16:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863353; x=1797468153; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5quzatOQq2ICSMxvyfrS5ebPNuXNKDEnc6QpwSGXkc=;
        b=d4mxli0t260PfmxSzHroidNGEWB4851ceYAubb5SoOyVdXWjEJK2Oaq/cVdI3Z9+Xi
         urRQv2md7OSAOhLwXDFbswbYGP7u9A3MwdRNHEc33TrV0V3mEyxXYI6n8odaAZcgRzLV
         mYnmnCG1BoKSOv9qTREjgX8FCtIG7bUf7QdIiU2YPyeNbwmKf1Gq8T0aaN9D9G2PL/9c
         6IIeGWppJWeAMT80yDn6JZ2+zJ3Upde4BcEAXP7Ye+zhDUN9qU2BAJgS/hkhHB8ge/oG
         rl3yp5XSqfE9kBQbfeu1St5kgwNI9z6mGYlBfWDhbJJrAJjB9yY4xUKk5FYhkFTdFyEP
         h46w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863353; x=1797468153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5quzatOQq2ICSMxvyfrS5ebPNuXNKDEnc6QpwSGXkc=;
        b=ie4Z2fHbM5G2whpMxFANi+SVVnXW9KTpf578LYkyCAPg/CPDsx+4qxJgod5HBCwa1m
         rCC273cBg0En2y4q5nW4AaWwvfewikwMYMXJJWFTrqlo7KToq+dfmvpR6r8cSQhBW2Fh
         gIyIEivC7tYBLss2Fv5X2pBH9oNSptesSnMKJr2/rvAZr9BvVvYzl77ICbJUnTACSO8n
         MYDRPjjJK+3et4VLCQOK/P8lFAhCYQ0EXI3Juoh2lCJhNc5Omy0i+sN7Cd0Ow4KKxZOC
         elGxOKTCDD+F7dZ5Lg2X/tz+UM9cjgu0PqxLxKgKIIBXQOx0C7JSpaYQ4syfYlp2MtR5
         IwNw==
X-Forwarded-Encrypted: i=1; AL+hErG3Es9r/lfrXHubOo+o9JoC4GxW0wMlABl7QaljoM0rlUMaWejQdp/XybUSfG9DgyKzmeBtng4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGwF9w3uc97vEPLEQh2rrjJyaZo6Jx3etjf5FecPPZSgpvZ4Z/Y
	80quQX8Z/+zk555Djt3qqiPccKdIZklIjteESt0m3cd7DZNi6qMNNqPO
X-Gm-Gg: AZFdTZfJ/Bjw4hEMDDe+i2lzLUAN8YAdK1BNqWmAgUPSZvbaFGPptF6qsZEPu/TWUS+
	aUuU6eFUrjaeGq89QuPyTWrC6i+g+VkTtM9dIruhLF4Y5UaW9fJqtA5DpVJWxRyMCUjceEZ+qDm
	3/IiAJaApMV7HWLiTdfXY0U66lpbg8SCy/fQwZ3EVMvDv7GF0aEEus2IWWiYW+OTYTA/d9+Q9wc
	nTFwikMgavJdl44VgtG+jNoub929MH4AvxvHsCtaDSOfkNwmqLxX5AQF+qSg07BzdSBrCXbhs4R
	xN6cNNNI8qX7jocfT7BkSTKTpU08Ji0VpygdUNe2jVdSs3TBqnO7MbgKbF5YxM6stlJckuhE+jv
	bH9mgziwppVNsKKwvdr0PBXLyPNRGj8EwyHdS+Ms5q9SkTTcv34CI3PR+QvUMsyGT0esQy+s5bs
	cuMXkvl8ZzGm5OGET6kyMGG6hGk0IsgfEZRS8yreKyjFwD4nHcKEngAXRXhkLSIQH+wZGigas3E
	URnTO8Gq9A96KlxHCbO2e0Xf47AT/F5n1nC+7z5igr2RqXECT8vMUPaEAcweN3IVIDT+x02o7Dj
	AzS9VzQKKOe1HKoq/cdOexiEeiUA2Zx8ciDkjr8S5lv7ZtEdSZUmAYGld4RdardjwoQegMuHnZV
	JxouGQpEBVrP3ySK86+mfXoxwl/dqfW9f6949gaAzkdttAg==
X-Received: by 2002:a05:7300:d10f:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389bc39c3d3mr4212015eec.33.1796863351859;
        Wed, 09 Dec 2026 16:42:31 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:938c:785e:de19:4304])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm13741808eec.9.2026.12.09.16.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:42:31 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v3 0/2] bridge: fdb: do not truncate the brport ifindex on flush
Date: Wed,  9 Dec 2026 16:42:28 -0800
Message-ID: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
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

bridge fdb flush keeps the brport ifindex in a short, so on a host
with an ifindex above 32767 it can flush every port or the wrong port.
Patch 2 fixes that.

v2 also refused an ifindex above INT_MAX in fdb_flush(). Stephen
suggested checking that where the "ifN" name is parsed, which is
patch 1. It also stops names like "if5x" being taken as interface 5.

v3: move the range check into ll_idx_a2n() (Stephen); new patch 1.
v2: keep the declarations in reverse xmas tree order (Nikolay).

Dave Seddon (2):
  ll_map: parse "ifN" interface indices strictly
  bridge: fdb: do not truncate the brport ifindex on flush

 bridge/fdb.c |  5 +++--
 lib/ll_map.c | 14 +++++++++++---
 2 files changed, 14 insertions(+), 5 deletions(-)

-- 
2.56.0

