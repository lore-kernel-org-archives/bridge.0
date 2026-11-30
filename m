Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065885;
	b=E5NfaiIWU5c0Ha6iPRW57rEyKNFM2MHpYRxp6YxgjnasirIM4VpTjzwp07RK6Iq2j00i
	 ed/YFwXR9PKz9ZUtCaPY2ExgJ4Uu1BqRD4wsHksa1pYUSgLuelU7d3/BOJWO+kG9b3BLV
	 NjFtoQm8dbpbU48R0oPTZu2SBWP38MwJJZ9bsdItJVe2BVpgc8xpGYk9VQPqUTzR+VI3N
	 /mT3XIwtriqg4y/SoM0AYmyhUn4eu+9AN6zIdmlpj+ZmVIxN0RgAS1K33a+BKcQgVOVbH
	 v8kw3KeVAcgyQZ6hwDtmYQbWWHRlOqJc4OEiEGVi/XeJruL3FLUsLJfkShZt3giOf7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065885;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cu6KAHqkTSC+3hwUYHOoXy5cK5jiPsowPFw6YhPlR00=;
	b=KgN74R3QP4Nb26qd2w4L5h05vPmtk2C9p7xt4fib3F7rlYuWN4dG8iG+FLedEHeUA2Vw
	 g2OHX7//fWvajVATP0Lp6d+toHJBPZatCFqhbLGOX0THv7qA4/hgX2VNNZPp6SSzNMjb3
	 45V09aFRP6NOCDdioBtyW2CJb28uqxwEzlo5zmJjimSvnrnqZgPZPSjBn5rN7e4xXpKR/
	 CDsfGVsEc1jkBn7uDF5wc+9pxjs+TjjGhTRP7zWwiESLRXz1worj4x9vXkD3SnUAISq64
	 VI4wHnoXgfHWtFj96wK4yIdKacmnp+5OiTWEe01CG00ww9upbRtVgKuz8GC8R5+lSrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jVddZdNW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F34606A331
	for <bridge@lists.linux-foundation.org>; Mon, 30 Nov 2026 19:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jVddZdNW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F26460766
	for <bridge@lists.linux-foundation.org>; Mon, 30 Nov 2026 19:11:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -0.25
X-Spam-Level:
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y641fpsaS5ps for <bridge@lists.linux-foundation.org>;
 Mon, 30 Nov 2026 19:11:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD9876074D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796065883;
	b=Tkxl75Hi+bi2nLPaH30l8EqMqpwj3cdK4gxRJ39cMDOVBTBGNyxfPjgAGb11vq8UND5m
	 pVm076CIs2b5+KUl97kNUibs9d7rfJBt8FYSYBlB88Gn9+4URAgHCsUFiCr05xjdNmU9G
	 UiWE41i7auGvCeWIPGkBepAf+uv+VkU64OzjESMGXaHOiqECPg1pVR530+pq8NtcWs51h
	 2lfeXlnr+OKUZQ5jqs+BzYnqbZKdvgcr110RJw8ZfgVNFlsWu96/5JFiKukQbLFZP7OXt
	 SOK2g7EyYmv+eirhZ1PptqIRYxie0RJgaY2sIT33GYmK9KFK2OUADemLCsXgTT3UQQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796065883;
	h=Received-SPF:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cu6KAHqkTSC+3hwUYHOoXy5cK5jiPsowPFw6YhPlR00=;
	b=dCAqPA/qjn4JvV9O4fcVeJdNYc/rAgonPO05unoaG9NbIH6ugkr2x/EnxSm4Od0bSmxT
	 3NeuEIkDiNrOB8s5rZc4WzJH1EgX8XCvhzZifIMr8EEWxFsrqDhuTmZuMW4WQCZKaVA4C
	 L5yAHhCDl77VCC673Hz0vEkAxjbu6xj86TFo/QyIkDbYYRexNOCCz1ftFLyNXXmB3a/fk
	 ZpvU0S0S50DTX/9V9KT3WUh2vaqYGUc8FGAVl202/ON1Dm5Mun/3mEkbiMOsXczI2ySQB
	 plHAnwr44tLXh3WXTIrRjnton+4oC1u7A7TWAJS8rdI7PQgNYauLHM5/b0OZ0SdAdyA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jVddZdNW;
	arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=stephen@networkplumber.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp3.osuosl.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jVddZdNW
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com [IPv6:2607:f8b0:4864:20::102f])
	by smtp3.osuosl.org (Postfix) with ESMTPS id DD9876074D
	for <bridge@lists.linux-foundation.org>; Mon, 30 Nov 2026 19:11:21 +0000 (UTC)
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1383095a91.0
        for <bridge@lists.linux-foundation.org>; Mon, 30 Nov 2026 11:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065881; x=1796670681; darn=lists.linux-foundation.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cu6KAHqkTSC+3hwUYHOoXy5cK5jiPsowPFw6YhPlR00=;
        b=jVddZdNWoEOigsK1icgfBNT1QZ4vSGnehILeOwtk0198hauR6uL/ld/+PwGwMbddt0
         krwoyC+R7fiV2kz+BmM7KwoUo5Lp3IAjnNQ/WEUEVl5EnqHsbIHX/0pQBQXfWzHtfXMY
         njGBrm3fvMg1ePTbYj0cKtE7fwxYomff1HqmU6UQ8z+vEYWGR4X+QJUAVKtFNEVkWM2O
         0ndR+lPp7adjIB0+n0T4Ivni58ASDJ1+qawQQVUcq6jiERRWcNp5ICye9uzRFrY62C2C
         2tgA4gT2d83/FlyZVnjWhfb4y22IpZAijGQmqUCduHiOw9aT7xSd+rX6BZejlF6xZbiI
         8U0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065881; x=1796670681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cu6KAHqkTSC+3hwUYHOoXy5cK5jiPsowPFw6YhPlR00=;
        b=OVPeuVXfyaTfmDAtqLUZSZiPZO6eFp30Ub7GtsT7RnqxmMl13ferjfUS5J9h86/3CE
         xzDtQmb7jf/T570gyjJ90/c6pazXx1aS6Brs/x1kFZUDmEicUeuAlaslnCD9Y5/q3aFf
         c7+if6wdWo8wCATwayeTV9ikPY9RX6Md/qfLR6PQ/R8QsewtC/4JOjpguqy23Y2ziOOa
         dAkz1Bco+ceUy7nyiJxNZadb7Mj17lX5Uvqp+uUYihkeLd+splDriFzSvif/Dkq8TSgr
         pTAY1M58OL0BubciHZ7wuZy3moCSMhUFmt483NXRMkqnxx3toxEV6qmRwXYI5fsqwfp4
         CjBw==
X-Forwarded-Encrypted: i=1; AL+hErHNsriBJWvlAqWPHGojLa1pxywOBNsN1Qpczs2BugxJd3jLWa3keEut3TZ1DUMbRwFJ6Ep7pec=@lists.linux-foundation.org
X-Gm-Message-State: APuU4Z9YkuTgayM13fH4TdqDDR38XP6hVo7E9Z1bprzFpxLIE5ccTypq
	d7ewjKHj/XTlb4DoF8Nfm8TMPBxc5yqk49BfIhTIO4dgBkxVQeqlFgm6U56znUSDr9g=
X-Gm-Gg: AZFdTZfpXkH7ZU9Gilxs+EGlGoHQEM8RL5aOzOxTIBDot40m/FX1GeJqXtKhOCoLyft
	ScwwpuaEbtjdDt1Ri3ZhZM28uJ0BkFWPOvdTZ/c1Va3UqzWi9efd9lchv+FPpnsz8vu4HZ3MASz
	vh4CkJqO+1Lh/5eWweOktu88UkKgS1BEWTM03OuNXG3LqvNuFe/UIUNkOXrQBTWc1WaxYzsCZN9
	QyjLMzzKZl+AJyDXVv1y0ofoaLChoz1GvxQZI+0jkOLmwXVARJWCbVzM0qWPLRydCR4qPJMVQP/
	gsQxaXT8NiUN9K/ji+XcRnZnVxvutIBOxDUejKoPnEvDg5OmhN43u/XpFo6f1YsDlcH/LpqRDLx
	QARye7zfOp3HJSs8qOZjbd96F1Jzn1VdmisNpdJy+1gUX85BzT0kWZi+6bMSH9P6bhzDHjvNnrJ
	XVuSpHLvbdEvSJVDriPrIPVibQbxMaS+7J/renO12TKT6WCK1PePKuUKX/x+QjwX9ESV+bnaudS
	/YQFzFDk6gRkXXkle+PgdwySrGWlZ///CWrXwBFQTRf+She0NlnUcJTkagnM3PUVjrk5YwNWfGT
	7+wTod8sZzwdbUIQpk2xlSL77PZaA69UXzYPy8/9bKDOpKJVzFEv43uxAgeitqxS3KtE
X-Received: by 2002:a17:90b:2e47:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b41c8fe15emr31442214a91.21.1796065880830;
        Mon, 30 Nov 2026 11:11:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Leon Romanovsky <leon@kernel.org>,
	bridge@lists.linux-foundation.org
Subject: [PATCH iproute2-next 08/10] bridge, devlink, rdma: rename shadowing locals
Date: Mon, 30 Nov 2026 10:47:09 -0800
Message-ID: <20261130184752.545119-9-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
References: <20261130184752.545119-1-stephen@networkplumber.org>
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

print_mdb_entry() declares unsigned int ifindex for the entry's via
interface, shadowing the bridge port parameter of the same name.

devlink opens a local handle named rth and iterates version attributes
in a local named version, shadowing the global rth and the version[]
string from version.h.

rdma's main() keeps its option state in locals named show_details,
show_raw and oneline, shadowing the globals of the same names that it
never reads.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 bridge/mdb.c      |  6 +++---
 devlink/devlink.c | 16 ++++++++--------
 rdma/rdma.c       | 20 ++++++++++----------
 3 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/bridge/mdb.c b/bridge/mdb.c
index 112deeb9..ccaf41da 100644
--- a/bridge/mdb.c
+++ b/bridge/mdb.c
@@ -279,11 +279,11 @@ static void print_mdb_entry(FILE *f, int ifindex, const struct br_mdb_entry *e,
 			   rta_getattr_u32(tb[MDBA_MDB_EATTR_SRC_VNI]));
 
 	if (tb[MDBA_MDB_EATTR_IFINDEX]) {
-		unsigned int ifindex;
+		unsigned int via_ifindex;
 
-		ifindex = rta_getattr_u32(tb[MDBA_MDB_EATTR_IFINDEX]);
+		via_ifindex = rta_getattr_u32(tb[MDBA_MDB_EATTR_IFINDEX]);
 		print_string(PRINT_ANY, "via", " via %s",
-			     ll_index_to_name(ifindex));
+			     ll_index_to_name(via_ifindex));
 	}
 
 	if (show_stats && tb && tb[MDBA_MDB_EATTR_TIMER]) {
diff --git a/devlink/devlink.c b/devlink/devlink.c
index b6b24b49..c839e92a 100644
--- a/devlink/devlink.c
+++ b/devlink/devlink.c
@@ -846,13 +846,13 @@ static int ifname_map_rtnl_init(struct dl *dl, const char *ifname)
 		.i.ifi_family = AF_UNSPEC,
 	};
 	struct rtattr *tb[IFLA_MAX + 1];
-	struct rtnl_handle rth;
+	struct rtnl_handle drth;
 	struct ifinfomsg *ifi;
 	struct nlmsghdr *n = NULL;
 	int len;
 	int err;
 
-	if (rtnl_open(&rth, 0) < 0) {
+	if (rtnl_open(&drth, 0) < 0) {
 		pr_err("Cannot open rtnetlink\n");
 		return -EINVAL;
 	}
@@ -861,7 +861,7 @@ static int ifname_map_rtnl_init(struct dl *dl, const char *ifname)
 		  !check_ifname(ifname) ? IFLA_IFNAME : IFLA_ALT_IFNAME,
 		  ifname, strlen(ifname) + 1);
 
-	if (rtnl_talk(&rth, &req.n, &n) < 0) {
+	if (rtnl_talk(&drth, &req.n, &n) < 0) {
 		err = -EINVAL;
 		goto out;
 	}
@@ -890,7 +890,7 @@ static int ifname_map_rtnl_init(struct dl *dl, const char *ifname)
 
 out:
 	free(n);
-	rtnl_close(&rth);
+	rtnl_close(&drth);
 	return err;
 }
 
@@ -4411,18 +4411,18 @@ static int cmd_dev_reload(struct dl *dl)
 static void pr_out_versions_single(struct dl *dl, const struct nlmsghdr *nlh,
 				   const char *name, int type)
 {
-	struct nlattr *version;
+	struct nlattr *ver_attr;
 
-	mnl_attr_for_each(version, nlh, sizeof(struct genlmsghdr)) {
+	mnl_attr_for_each(ver_attr, nlh, sizeof(struct genlmsghdr)) {
 		struct nlattr *tb[DEVLINK_ATTR_MAX + 1] = {};
 		const char *ver_value;
 		const char *ver_name;
 		int err;
 
-		if (mnl_attr_get_type(version) != type)
+		if (mnl_attr_get_type(ver_attr) != type)
 			continue;
 
-		err = mnl_attr_parse_nested(version, attr_cb, tb);
+		err = mnl_attr_parse_nested(ver_attr, attr_cb, tb);
 		if (err != MNL_CB_OK)
 			continue;
 
diff --git a/rdma/rdma.c b/rdma/rdma.c
index 253ac58b..9d775478 100644
--- a/rdma/rdma.c
+++ b/rdma/rdma.c
@@ -100,10 +100,10 @@ int main(int argc, char **argv)
 	};
 	bool show_driver_details = false;
 	const char *batch_file = NULL;
-	bool show_details = false;
-	bool show_raw = false;
+	bool details = false;
+	bool raw = false;
 	bool force = false;
-	bool oneline = false;
+	bool single_line = false;
 	struct rd rd = {};
 	char *filename;
 	int opt;
@@ -121,16 +121,16 @@ int main(int argc, char **argv)
 			++pretty;
 			break;
 		case 'd':
-			if (show_details)
+			if (details)
 				show_driver_details = true;
 			else
-				show_details = true;
+				details = true;
 			break;
 		case 'r':
-			show_raw = true;
+			raw = true;
 			break;
 		case 'o':
-			oneline = true;
+			single_line = true;
 			break;
 		case 'j':
 			++json;
@@ -157,11 +157,11 @@ int main(int argc, char **argv)
 	argc -= optind;
 	argv += optind;
 
-	_SL_ = oneline ? "\\" : "\n";
+	_SL_ = single_line ? "\\" : "\n";
 
-	rd.show_details = show_details;
+	rd.show_details = details;
 	rd.show_driver_details = show_driver_details;
-	rd.show_raw = show_raw;
+	rd.show_raw = raw;
 
 	err = rd_init(&rd, filename);
 	if (err)
-- 
2.53.0

