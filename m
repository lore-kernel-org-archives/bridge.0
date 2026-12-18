Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597440;
	b=ltKbdUDLS4Q9VkRWmmazK7mjqSIrVg7yU6dmKSedDn7WR1orSVsIrJVTbLSTJNrM8CHD
	 2On6TpSiRHyi6RRuEM6VyD757vdEuY8pa4WSGRTKzBahtXuwXAg66rO/iPzUuCq+6jnIP
	 KVBpXlvR2H4+G7RJyJ8xqOC7zH5G4KU6gPXJ4+iNCrjjiVKXgWCWc4n3eSi35b/lC9493
	 krGLslMZestZ7SO1g6ySIpDUpFFQn8xD/juvwqUa4nMdCh3P+PMLxnoHvBoMvfCaX34p2
	 Gpa/AaBkiS6FHWDKmyw96HGStYwjoJpFI1ZCszVsTeuJbwboIrkmozfPraw+QNH5eiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597440;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=kePrHxSu3rHs2lnr6d/UW3tnw4U4/emBI36RtqNeMi4=;
	b=WgTfIpuVHFDcq5AlakkimrmkG8NDZywANl3TKj2xXhYU4+HxfMJgK5/UGJLKXFnZx7Zn
	 PWgJuwb2bY1g1r+RU7Juex07u8Y5ZrjEqSKbThjgp46IS2WZ3YcMM3rYwpVTe1w5v60qh
	 9OwDOMj5GjaZf+0oGv/cyJo8FHwFEIdRsaYikYmgd66fIsKhvEB8jOHZ2UayQ8hXJYPKd
	 Wo08202s92H0AuKu73mQJ0q51qiStqWwMB9sQhAfnuooVrkSukDTqQiA6Hli/hlK7z7QL
	 rcKWdIx9pbeN8xbCvzN67apOptENSBGtJP3ETnlmH7rIuo4jucooAW3UmR68tR2pQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hXpoUsez;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5CF606A6AD
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 12:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5CF606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hXpoUsez
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ke
	PrHxSu3rHs2lnr6d/UW3tnw4U4/emBI36RtqNeMi4=; b=hXpoUsezpQNe7y5Mw8
	86xIYLqt9289KF9xewZZst1705z/HddZAIHhahUyV6gPMK5ksyCy/trNG4Q9sikK
	sVNzqQJEka+giv63djMsCYbrxQJeuJ45IMWU19VaIZ9FVpayO5oNKgUzCLPVsskX
	JKv8EesyrW98cjS/t4ck67DJE=
Received: from DESKTOP-0ABENPP.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDHD7S_KCVrHZ8SMg--.6186S3;
	Fri, 18 Dec 2026 20:36:26 +0800 (CST)
From: cheng-zhongliang <codelogic@163.com>
To: netdev@vger.kernel.org
Cc: bridge@lists.linux.dev,
	cheng-zhongliang <codelogic@163.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/2] selftests: forwarding: test FDB sharing for an existing VLAN
Date: Fri, 18 Dec 2026 20:36:12 +0800
Message-ID: <20261218123613.12752-2-codelogic@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218123613.12752-1-codelogic@163.com>
References: <20261218123613.12752-1-codelogic@163.com>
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
X-CM-TRANSID:QCgvCgDHD7S_KCVrHZ8SMg--.6186S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1DWw45GFWUCFykAFy7Wrg_yoW8ArWkpF
	WIg3Z8JrW8X3W7Xan3Jrsavr4rZw4kJa1FvrnrX34vyr45XFn2vw4DKF12yrnruFZaqFWS
	vr9293WkGF15Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zNiifUUUUUU=
X-CM-SenderInfo: pfrgvzprjluqqrwthudrp/xtbDAQpgQGslKMp-WQAA3h

Enable fdb_local_vlan_0 on a VLAN-aware bridge with an explicit MAC
address. Add a VLAN to a port before adding it to the bridge itself.
Check that the local FDB entry for the bridge MAC is present on VLAN 0
and absent on the configured VLAN.

The test failed on the original kernel due to an extra VLAN 2 entry
and passed with the fix.

Signed-off-by: cheng-zhongliang <codelogic@163.com>
---
 .../net/forwarding/bridge_fdb_local_vlan_0.sh | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh b/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh
index 694de8ba9..151cdcbbc 100755
--- a/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh
+++ b/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh
@@ -27,6 +27,7 @@ ALL_TESTS="
 	test_d_sharing
 	test_q_no_sharing
 	test_q_sharing
+	test_q_sharing_existing_vlan
 	test_addr_set
 "
 
@@ -366,6 +367,27 @@ test_q_sharing()
 	do_test_sharing 1
 }
 
+test_q_sharing_existing_vlan()
+{
+	in_defer_scope check_fdb_local_vlan_0_support || return
+
+	RET=0
+
+	adf_ip_link_add br address "$bMAC" type bridge vlan_filtering 1 \
+		vlan_default_pvid 0 fdb_local_vlan_0 1 &&
+		adf_ip_link_set_master "$swp1" br &&
+		adf_bridge_vlan_add dev "$swp1" vid 2 &&
+		adf_bridge_vlan_add dev br vid 2 self
+	check_err $? "Failed to configure bridge and VLAN 2"
+
+	if ((RET == 0)); then
+		check_mac_presence 0 br 0
+		check_mac_presence 1 br 2
+	fi
+
+	log_test "802.1q, FDB sharing when adding an existing VLAN"
+}
+
 adf_addr_set_bridge_create()
 {
 	adf_ip_link_add br up type bridge vlan_filtering 0
-- 
2.43.0

