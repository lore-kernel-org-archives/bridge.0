Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479499;
	b=focyBUJEF/npBc2DxgLQ3GNcYKan2Pli6Aa9L+F9Ur7aHcQf7feVLZkzZ7dF2/GgKI57
	 yVR/PknfWCy1EmyUzsbJdR6O6kxfnF21G1GyMF3+wU7POcYEOMxWAkjNtLwhy4aCKr7+z
	 0QVay7HVd746lm7PeuXeS68OVh5zNDp8HiZEuRn2JgeV2f71KDLAr7pFnwGmtkV8C8ipX
	 PCUeA2dYkL+tSDZLH/BQrmzq+lNHZXw/Ta1XuZI1AL0RXIhiIRfPvgvhSVJsWW3EOrFhH
	 J08WHHCsfizyxtD51G3OfYiXn5Lp7isZ/OqvjzMfmEYMJQV5GO1YnnBMLt+enUyLA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MUxnb6xABeQqkDpRhHgA9f76mdS4PviZTblJWmkUjwk=;
	b=Vw1OQlPrqdct4c5eRJEL6bDYLuONZ4wzH2t1iFICTjUYOdXseyOg509PQ0beEODc9sl8
	 hg7QYpM6dR8HZ8O58hcFTHxt6FtvrlCK9yEo2D5iWetSksCcuM7N3txZH+y+IwiowzFXS
	 Ue9AmVDUi2DOeOv3IXdyDJ/S3Mk8eQ2m5fkGR7u28PZotWyt75j5t+4JHTI1TuwJrom1W
	 uh88jYrQ1r3UPvkqYoz8MvywznmEYjksmM1Bm46ymUNivjQYLsotCZb7VZzG9Fdacav8A
	 V3tl0NCFL8D7nv9coOZKmqLEyqQfgbSb31MSJtf6Rv2aGfmQ3YUASO/yssALV2lXddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XbuIqkFv;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A70C606A335
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 17:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A70C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XbuIqkFv
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so4160939a12.3
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 09:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479498; x=1799084298; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MUxnb6xABeQqkDpRhHgA9f76mdS4PviZTblJWmkUjwk=;
        b=XbuIqkFvomlCGXqbQ+0oCY/QdDGMxINLm4/nx8ayV6HQ0mUvoLPkLLrZL/sBonlsyV
         BnPPO/7rffzCF8g99ymkqa74J7y/3rABbucWvRn4Z96nNCjH6+w+kUTYr6XwUSHQV7Sh
         7wALE2b/1rhL7vYDyjhimBg/0XfgUtQYNd405oZncrhgMhVWq51DQxbbigKcXuBu8OVU
         iEb+ProRTZItPZrlhbj1GFH3RzG6IDuQkQYlxX6WukPIVrjjL2QgCs31nfqwTRJvsD6U
         oxuxpNBAUhXicEDOpurT2IRpIuOwSUMSwGUJXfE+ZLryq+uJj3QCGVbGCmVmhG8872my
         yHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479498; x=1799084298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MUxnb6xABeQqkDpRhHgA9f76mdS4PviZTblJWmkUjwk=;
        b=L1AL3X4urnGLrrk7oXqFKuKrkLas8MeFMKryEAlfTHlAFCFNU0Zq7TabCH2vb11fU9
         3b5URYgGmrF6OcgTjgTEWlQswZ9aL3+7xKMO0MlDvHpg2YXZXRecA0k+MeyDq94BX07O
         GhLpgdFO5bdpcpniFlinwt1EXd+krcMZA66syRglwnGJM27ctSTw7p5y/DHb2sak0auf
         WXtNsCUnw6GLF5PigJ5JG9XRfj3/GLBAoGk5TBEML9tDQ207WZH1abVk3eloFlKceF8m
         flmMs9bV8UpJwNGMP7QaaWC/txvQWB2k6AdferBbVC3VdZjQUpwgbyRYn02w0Obp1Q8+
         ciew==
X-Forwarded-Encrypted: i=1; AL+hErFgyVVD+hyhCchdYlaKrxNayK3ytU/TmZ7Ef0hOzcisFeRaaoEv8mzF5ZQ0pHwfLCC56g8MKss=@lists.linux.dev
X-Gm-Message-State: AB4q+uECmTDs+4lhaY3tpRt9/K4Kdws7v3abwsCRVSvE9XcLMwdsPpu1
	lyInlyHqMM6/xnxQNtS+AVpKbRDWmVGHcZxVj0xov9tsWl4+Dt5E/ojDIgRhMG/9WA==
X-Gm-Gg: AZFdTZd+IAAmgptQmbfioyZcdpkV6k8YHLYOj4GUFnRwQgAKeTRzU7n2hh9orW8RBHe
	QKIZ/+R2sODcirf1xKMcQLyyRZ/jz0Xbox2TwM+g3Uo+dDJjM6SvmRL+9oLlIeEp9ayGh22/gdI
	qZ4R6+WqcuuN/qRNj+9WhvONi08UOFaP1hqLIEJihVzeaSY1qXzjqcJPTqF3kDbb1tZy4qRdHvN
	ryxgm9wtwWiL3v5CahbUwrpoRXwXrN2rYh4hjyKrd2hT8vcA0+yeoJ480mS+3ijfNr2olinT5bW
	l/IwiEj8ncA3N1td6gHap0UzHzoAp9dxPRkpjEZZZcbIdP+W2X+lgK3nyl8ByFppfbKo2TtEHi1
	73UpNhAREmyNNizbGcHvPb+PY5EicUFbnzMjU+5ZWw1YHg1HwkFMjWf0UZOHHQ3ClwkJM63+nU/
	CmsQVzgefnppLt0UHqMQkILRSlwqy25UaIeLMLnto/ae0KIaMDz8SzYSjusAXIbCkXXPSQlgJw8
	Vm2tI7RKN1Enok69drqdzSTHWWfyH0k3aQdAgcJFCRu+VTODT8kblrPsFcd+1673/b0cmwGIzYQ
	9ndZAnHqNBkbKO2geUKwNj9OT+hq+/z4sI3G4Gt4WLz/RwwoTyQnaRFndCF/XE6Xyu6OweP5ueL
	LuvodLKl/Ck87b1axzrfrbQ8LbsRMc16+C/fKZAeVN3VcwAGkM+xP51AbDPqN3QkbDd0+AWHi8f
	o/Nthw3biOQj/xLEcDu+5qDq/QTNzcEQcXOJZ2ifz8Mj1euTB2K0w5Ik0Ct3gf4IozMHrxbepLt
	pPjrmGhkS6HFg/xpJo4m3uNWGeXPEbRuSERYNQq1TiuLcvFDSQMX/afSQjIJCC+NF9RNKPTjDpw
	v6KSQGW8bdnWAs8XrRLWm1F1wIT6vJVEHnqZGVh+asaqeeJYCMV38iL2Su0CaQ==
X-Received: by 2002:a05:6402:42cc:b0:6d9:bd88:c806 with SMTP id 4fb4d7f45d1cf-6d9bd981ba4mr4497453a12.8.1798479497459;
        Mon, 28 Dec 2026 09:38:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm6492147a12.7.2026.12.28.09.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:38:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH nf v4 2/2] selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a bridge port
Date: Mon, 28 Dec 2026 18:38:11 +0100
Message-ID: <20261228173811.3078484-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228173811.3078484-1-julius@bairaktaris.de>
References: <20261228173811.3078484-1-julius@bairaktaris.de>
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

Route between ns1 and ns2 through a VLAN-filtering bridge that has VLAN
10 as the untagged PVID of the port to ns1. ns1 tags its frames, like a
switch that adds the tag towards the CPU, and gets the replies untagged.

The connection has to be offloaded with the address on br0.10, on br0 if
its PVID is 10, and on veth0.10, a VLAN device on the port that takes the
frames before the bridge. It must not be offloaded on br0.10.20, where
the replies carry VLAN 20 only, nor in VLAN 20 if the port sends it
untagged as well, with the address on br0.20 or on br0 with PVID 20: a
frame from ns1 that looks like these replies is in another VLAN.
check_counters() takes "slow" for these three.

Each case runs for IPv4 and IPv6. Without the previous patch, all but the
one on veth0.10 fail.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947d..2187aa95f6ed8 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -239,6 +239,7 @@ make_file()
 check_counters()
 {
 	local what=$1
+	local slow=$2
 	local ok=1
 
 	local orig repl
@@ -253,6 +254,19 @@ check_counters()
 	local max_orig=${fs%%/*}
 	local max_repl=$((max_orig))
 
+	# no flow: the forward hook sees the whole file in both directions.
+	if [ "$slow" = slow ]; then
+		if [ "$orig_cnt" -le "$max_orig" ] ||
+		   [ "$repl_cnt" -le "$max_repl" ]; then
+			echo "FAIL: $what: counters $orig_cnt/$repl_cnt," \
+			     "expected both above $max_orig" 1>&2
+			ret=1
+		else
+			echo "PASS: $what"
+		fi
+		return
+	fi
+
 	# flowtable fastpath should bypass normal routing one, i.e. the counters in forward hook
 	# should always be lower than the size of the transmitted file (max_orig).
 	if [ "$orig_cnt" -gt "$max_orig" ];then
@@ -847,10 +861,132 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Move the ns1 side to $1 and its gateway on nsr1 to $2, transfer a file over
+# IPv4 and IPv6 and check the counters, see check_counters() for $4.
+test_bridge_vlan_dev()
+{
+	local dev1=$1
+	local devr=$2
+	local what=$3
+	local slow=$4
+	local mac1 macr
+
+	mac1=$(ip netns exec "$ns1" cat /sys/class/net/eth0/address)
+	macr=$(ip netns exec "$nsr1" cat /sys/class/net/veth0/address)
+
+	ip -net "$nsr1" addr add 10.0.1.1/24 dev "$devr"
+	ip -net "$nsr1" addr add dead:1::1/64 dev "$devr" nodad
+	ip -net "$ns1" addr add 10.0.1.99/24 dev "$dev1"
+	ip -net "$ns1" addr add dead:1::99/64 dev "$dev1" nodad
+	ip -net "$ns1" route replace default via 10.0.1.1
+	ip -net "$ns1" route replace default via dead:1::1
+
+	# ns1 gets the untagged frames on eth0, not on $dev1: no ARP or ND.
+	ip -net "$nsr1" neigh replace 10.0.1.99 lladdr "$mac1" dev "$devr"
+	ip -net "$nsr1" neigh replace dead:1::99 lladdr "$mac1" dev "$devr"
+	ip -net "$ns1" neigh replace 10.0.1.1 lladdr "$macr" dev "$dev1"
+	ip -net "$ns1" neigh replace dead:1::1 lladdr "$macr" dev "$dev1"
+
+	ip netns exec "$nsr1" nft reset counters table inet filter > /dev/null
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "$what" "$slow"
+	else
+		echo "FAIL: $what" 1>&2
+		ret=1
+	fi
+
+	ip netns exec "$nsr1" nft reset counters table inet filter > /dev/null
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 $what" "$slow"
+	else
+		echo "FAIL: IPv6 $what" 1>&2
+		ret=1
+	fi
+
+	ip -net "$nsr1" addr flush dev "$devr" scope global
+	ip -net "$ns1" addr flush dev "$dev1" scope global
+}
+
+# veth0 is a port of a vlan filtering bridge that sends VLAN 10 untagged and has
+# it as pvid. ns1 tags its frames, like a switch that tags what it hands to the
+# cpu.
+test_bridge_vlan_pvid()
+{
+if ! bridge -V > /dev/null 2>&1 ||
+   ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2> /dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	return
+fi
+
+ip netns exec "$nsr1" sysctl net.ipv4.conf.default.forwarding=1 > /dev/null
+ip netns exec "$nsr1" sysctl net.ipv4.conf.br0.forwarding=1 > /dev/null
+ip -net "$nsr1" addr flush dev veth0 scope global
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+ip -net "$nsr1" link add link br0 name br0.10 type vlan id 10
+ip -net "$nsr1" link add link br0.10 name br0.10.20 type vlan id 20
+ip -net "$nsr1" link add link br0 name br0.20 type vlan id 20
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+bridge -n "$nsr1" vlan add vid 10 dev br0 self
+bridge -n "$nsr1" vlan add vid 20 dev br0 self
+
+ip -net "$ns1" addr flush dev eth0 scope global
+ip -net "$ns1" link add link eth0 name eth0.10 type vlan id 10
+ip -net "$ns1" link add link eth0.10 name eth0.10.20 type vlan id 20
+ip -net "$ns1" link add link eth0 name eth0.20 type vlan id 20
+ip -net "$ns2" route add default via dead:2::1
+
+for dev in br0.10 br0.10.20 br0.20; do
+	ip -net "$nsr1" link set up dev "$dev"
+	ip -net "$ns1" link set up dev "eth0${dev#br0}"
+done
+
+test_bridge_vlan_dev eth0.10 br0.10 "untagged bridge pvid"
+
+# ns1 gets the replies with VLAN 20 only. A frame like that from ns1 is not in
+# VLAN 10: no flow.
+test_bridge_vlan_dev eth0.10.20 br0.10.20 "vlan in untagged bridge pvid" slow
+
+# An untagged frame from veth0 is not in VLAN 20: no flow.
+bridge -n "$nsr1" vlan add vid 20 dev veth0 untagged
+test_bridge_vlan_dev eth0.20 br0.20 "untagged bridge vlan, other pvid" slow
+
+# The address on the bridge, which has the pvid of veth0.
+bridge -n "$nsr1" vlan add vid 10 dev br0 self pvid untagged
+test_bridge_vlan_dev eth0.10 br0 "bridge with the pvid of the port"
+
+# The bridge is in VLAN 20, an untagged frame from veth0 is not: no flow.
+bridge -n "$nsr1" vlan add vid 10 dev br0 self
+bridge -n "$nsr1" vlan add vid 20 dev br0 self pvid untagged
+test_bridge_vlan_dev eth0.20 br0 "bridge with another pvid than the port" slow
+
+# veth0.10 gets the frames of ns1 before the bridge does.
+ip -net "$nsr1" link add link veth0 name veth0.10 type vlan id 10
+ip -net "$nsr1" link set up dev veth0.10
+test_bridge_vlan_dev eth0.10 veth0.10 "vlan device on a bridge port"
+
+# restore test topology
+ip -net "$nsr1" link delete veth0.10
+ip -net "$nsr1" link delete br0
+ip -net "$ns1" link delete eth0.10
+ip -net "$ns1" link delete eth0.20
+ip -net "$ns2" route del default via dead:2::1
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev eth0
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns1" addr add dead:1::99/64 dev eth0 nodad
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
+}
+
 test_ipip
 
 test_bridge
 
+test_bridge_vlan_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

