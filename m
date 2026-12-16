Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434332;
	b=oLNN1zWY1Cds2HATAmU78L/zvaGBqdwPOxdWYZtSKvbuXVunpf682+NEcBIAqllAZzPe
	 qIRDvE0884PC5eDkBGhj2qk9gRtyL1wxyGOsoCRDGQTQ4eTjl09NCttErjhwTE3t1lpDY
	 a7Fn6eIWpiJkMTsiG+Ce5VyBDjXBAfXcVhNeZ8ykY7Wtxx4eiqJ+bkymifC7bjRNft8KH
	 zYqdD4jQzIRkTP7RgKuMjIjnV5ixDwxfDfGKQLD93dwrArv5nLzCY6YA4Hwi+FBo0Fw1J
	 EFBXdU7UWsOKjjWyZl8vkk/nztXlWG+t5AEfVaHVx1JfNwVI2hP9Ok2HRJ4ERtJbSdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
	b=QRoseY4VOTUS4pBOvbRl/Hpr2PyJQErpRifunwrWC6aC4fJwHgmSsHDhuDKYec20o7RU
	 DLWxtFiFVznnrHgYHsJ4i45gj9bYiAij8KyRR5nF0hJUTfBCypIM4dvxL82VKmH3QwLLu
	 /N27H5Ru/I2y7uxCMK5BH8ArfWT3J08CoJc6ysEpJdvDh6eyYKrErwXt/Ijg4q9/IIGVN
	 3Ch54gk2Pc7U1hztu6MyuAMWSUyGVkdVqrXIt4BXx2xKeGdy9xRNL9SdCRV/vW9xsUP29
	 OsAtX+D1euHSI15MWowja/P9TcQgBKs4FOcgtG1JqT9Nzztv1kdansBzKKw7vLRmh3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQ8WHs+D;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE6A606A329
	for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 15:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE6A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQ8WHs+D
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1093633a12.1
        for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 07:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434331; x=1798039131; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=xQ8WHs+DNYWrmH5p8b05BxFb13H0cbqcWWN01CCyswtd6yujGOGWEjxLJ7tBbEMf11
         52YI55jQ4rmQNj3fd2fmYpGGPJB0dtqHKEo/wmaWJ4VL/JBmlMSEBadakDtsyb8XkJWR
         KB+dwC7kKwwDDO1cny8Npg1uL40AlXG/LofYEw6cd1j8UPGsS+PZTkDPVgyQng1kSkOZ
         /TGRkkPn9Eg6rSIG2qqV4SQpPgrg2JBfAfzJDYL1mCa6peXuyZz0EKKCGmttZPRDb7lm
         jh9NKVYLqodgKUy9xEAw26m9LmcdTuMYjZgUd92AOS8TnW702vya9e2PQUzuyKr2rcbD
         n/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434331; x=1798039131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=OYYbvyxcb0ddb6eWKzAZFqdJyMc8gncOHFCATslCIdw4zfG00Vt8c6aVY6ydltLi7x
         ztr9JE9QvbV1TWg5kaddxjCYjFIT2eeZ5/6AM82+wOHbHzI9VFjUEPZO7jcVGyi5pBbB
         mW9+qJDguiWDZGGqeHVq6e4cnmPQwg+IuD2p9ABNV61Jq4kVoFaWAwcA3v4tGCrjWpeT
         9VDvaMN6Xp368PyG7cC/YHK1yOSNhc5O3fPP9lkOXgO7Osd6SWM5WLIlfcPCNSrHXj8n
         9ZOtbRG/QQeXP8i7LraAul4eNDMPC0UmyrOEDtAW50qCRA0NFA+fGsAkl3NkhBhN3MKs
         HA6g==
X-Forwarded-Encrypted: i=1; AL+hErFy5jyqgSKx7uWU0KOcMtLSjzJSkXyHuMX3We/Yv/ZKKEtWNY7U1dv4jbdU64Bj9zgSSW/V3VQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGkcUlrvM9ouOiqQjclk7jfIzTKsNlItRYW8OTqbkK6lefnwcW7
	9Z5JxcUSKTY2kqeBmxI8cNqTAqo57cvkEEHTVM+joLXE5Qq8rqiQuHJw
X-Gm-Gg: AZFdTZffM7yST6sPJEgAxtKg3++8TcynBnuMAJJz8LValOz7X4UFF7yuG3vHE+NvHlv
	laTpDpuh5Y+hYGkEXakGwbEArnsnTCQHcMCySNrM+POE/0dgA8p6A9slKTQn6QpmI5qDKF2WGJx
	cl1cuyfTx/ow1FU7tW7GvVYgJJ9Lo5Si2mAa57TBO4cMqAyBfBdrixlw9P/ipTFWvZCQEx5i/sH
	0fKMFg8CzthdRt69InBv/F4yNM3i1F2as9f1CHDvvbh2GClZUhNsVf0fzDO7IQ9zuDiFDXdK2/P
	8Xl08S5OWWJEQrJQRcHoh2alDbC3lJUrNONKavFgk3UksGWgqhtfOKmR4QetWWVNAuyGrAOGdpX
	uc79Q+UrkV6NqfQuVnDS5dndEd1xlRYan5UV2Oi1XcFzN18sh3po7MSfzPLXdGXtDtIJoiyoNCl
	6Hi2jDhei4JRVeoWqIW5BeWrLael1VtOq4360ylnhCr3ZI7IQ0Sx2m0KiJGhnTpbuf7jdekbDrI
	2NCLA/ipa816TUwuNBtSWCDIA36HSTBc0A9sRWa50v1lLQi/JGopwlwBlAXQhnpd1yinrv7jTEr
	LLaBen2JDTh1JY98AOGrUGeysAgwWuarJAewxJpXwJyOgKW8UGCfiZ7LaYgzkpA4YFGdg89MZzv
	yWCTP
X-Received: by 2002:a05:6a21:e101:b0:425:9228:aea0 with SMTP id adf61e73a8af0-4282fffedaamr2960239637.38.1797434330725;
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 3/4] net: ipvlan: Check netlink credentials for cross-netns lower devices
Date: Wed, 16 Dec 2026 23:18:15 +0800
Message-ID: <20261216151816.29692-4-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

ipvlan_nl_changelink() and ipvlan_link_new() check CAP_NET_ADMIN in the
lower device's netns with ns_capable(), which only tests the sender.  A
request sent on a socket opened by an unprivileged process in its own
user namespace can therefore change an ipvlan whose real lower device
lives in another netns.

Use rtnl_dev_link_net_capable() with the request skb so the socket
creator is checked as well for implicit-destination messages.

When the device and lower device are in the same netns, the helper
uses the existing upper rtnetlink authorization. This patch
depends on both preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 7cc9f7003a96 ("ipvlan: disallow userns cap_net_admin to change global mode/flags")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ipvlan/ipvlan_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 6197d431d71e..9691c5dae156 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -507,7 +507,7 @@ static int ipvlan_nl_changelink(const struct sk_buff *skb,
 
 	if (!data)
 		return 0;
-	if (!ns_capable(dev_net(ipvlan->phy_dev)->user_ns, CAP_NET_ADMIN))
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(ipvlan->phy_dev)))
 		return -EPERM;
 
 	if (data[IFLA_IPVLAN_MODE]) {
@@ -613,7 +613,7 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 		struct ipvl_dev *tmp = netdev_priv(phy_dev);
 
 		phy_dev = tmp->phy_dev;
-		if (!ns_capable(dev_net(phy_dev)->user_ns, CAP_NET_ADMIN))
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(phy_dev)))
 			return -EPERM;
 	} else if (!netif_is_ipvlan_port(phy_dev)) {
 		/* Exit early if the underlying link is invalid or busy */
