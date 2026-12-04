Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424984;
	b=hdWZF7hu+FU3GIi72CMW4kSQ6+67Gy+dtPqJpXmPvQxjr7H7aOg//9i4bexReMezTlT1
	 FP08viwTHpaQPjhl9m80g9i5Og4NtLCNSiEtOVeL6cs5x0ORVtoG9vknfyDucgCmL84Jv
	 Uc2h+V5GpupSNqCCpkCsNKNQ5FcMjpD8bDiuZGrPF3RAl4sKbm54nRHvmhngsvnrH31lM
	 RwpZ0Pfq8/rqLZ+CHNzO04vaYsFtJ8InZYGbzOClNemY/APIXw3l1TIBuwBmyPxiD7dwP
	 kpgXTlnXotc1k5FTLe46tui6yzbUJXi2ObeZ4ZSsK41MUaeO0mRgv6HuCpxAmtm3XUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424984;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=26g4nB8bAaqnag8aJknlon5xNrzQPDZAppxundtFlW+g6ktRA+lhoLHTWUpFOq5CCaQd
	 2xgPPRot/b6uwOD59FeuIVkAd3jC7SWV/P7cR7DXwUPZf6OCJWM8Kc+/NPi1mxav7zlx3
	 fZOBnbJAV4p2E4gEn4572C4znOKLE9xF16pqTeNZ81VjQ6xwmtFa9YgsZtSjfbOYurNZ/
	 F9ReRfS5GQCJkuKLr8TA8Md2ZodjBjjbCIjhV3aYiOsi5rX5BGmHTszEvfTqafl3KQxAy
	 XR5xwIYo8fsbMvCsW9Hg5e5G61kWn9pts8i6o8Te+9h9UT1K0Scy7oqvhGHjzoX+5Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gxCOxMwM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE5A606A322
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 22:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gxCOxMwM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796424981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=gxCOxMwMCyZoqqxmN0oRs6IyWhq3uoJBGx6gGUZdgdcPXPoofgasQzAxH/R5MjpNplKUtD
	u9SGKcjfAqa8qcjz78SvkiRj9lWrF1QFj+p+KfmN3Hny1DoMjYOQjjyqkkUCNGFMlh5POb
	dRBsxclrCtiSHHqWpYhTLyJT6/JpgRA=
X-MC-Rep: binary re single
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-534-mVDLUh15PuuXvP6fvCp4CQ-1; Fri, 4 Dec 2026 22:56:13 +0000
X-MC-Unique: mVDLUh15PuuXvP6fvCp4CQ-1
X-Mimecast-MFC-AGG-ID: mVDLUh15PuuXvP6fvCp4CQ_1796424965
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so2813319eec.0
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 14:56:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424965; x=1797029765;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=VjV6gCxfB1sTwIS6YJhv+StcAieu66Sxo2th95g7HWDcfR9vxYFdbvSNqRkcWwe9uo
         JA1kX1BrD/s/e+IWnpr9vcbjh53NjEALmeZefqo4Wye/DeFXZD6iz9vr4bdW7OrDIAME
         nQZQFAFMQt0xWuDzYRzy23C5gyP7MAr5ss9PxYDJqwTQiztAQWNzt7zZlsKWYnfIx95u
         ffwnpXYwZrR6VnNP+NtW8Y7zOfyApRNUtYLhWtXbHK7Q+TCPCbAzMgZMaAOPpGlN8S8u
         KxemciwBiMPNGBD/41bnMGqCmckMFPr/+E+kpn2Otv0sQKM0pTwDIwrQ3nwVKu1CwJEK
         blXg==
X-Forwarded-Encrypted: i=1; AL+hErHo8qvHNy1KCuFM8ZcywiQPs/cnfQk1O9rB8SoEInI9FFLHLzdDvGnqWAAYZIuD8/r5xhjfROg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEujkx+fkrL8J5SEVH7enN4KihgOeG7ikAnj4ShBd7leaWshlLm
	b1IWcI56l+CeFVjJqGvip1glie8z8sRm05odpjTMBDvQQU6pn0rhsOHgAxCSmkP3QK1mxmlJ4Nv
	j86QQq0iAZ52rJ3IjLdLM+62ofFYthI2FfNrkbwchVhs57gnzlxS0XBjktjlUQv8Pv+xPgwOYrv
	57vQPRL1KVThOF0ZEmwMTic2sKZ6QENi33
X-Gm-Gg: AZFdTZdaFDxvw/FMLeQ0ccAEHEpE2iAWjNRHb53vdYm51SuWyfw2j1da8Bc+WLLWNtJ
	2DGW8FDj9SVVwPXQeEqrGsEO7HHdcP8uQAv81gFGqdjfINPXRQAkgYwsZoMRLPhfCIh6QZkRtvU
	mPfhunUcmdi/TqApJa4WmX5BHBDIXwyx9ecjUNHzEr+lqNgmAOQqPdAhTt6hFdiwE5WToqYUrZc
	S/AjT/W7tOvefXhpnw=
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id 5a478bee46e88-387521c81c3mr2956454eec.39.1796424964861;
        Fri, 04 Dec 2026 14:56:04 -0800 (PST)
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id
 5a478bee46e88-387521c81c3mr2956426eec.39.1796424964392; Fri, 04 Dec 2026
 14:56:04 -0800 (PST)
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Thomas Walsh <thwalsh@redhat.com>
Date: Fri, 4 Dec 2026 17:55:52 -0500
X-Gm-Features: Aa3M54pdyc_2x0uSmKQVh_2jM5IbgbmJFmQxu-AkKLo7kZntcgljs0c9DhmBlQM
Message-ID: <CAD+aA83UT-jXQ+hS1VjrCd2-VLtfVt8iY8gQ2ZKewqmce2Nq+Q@mail.gmail.com>
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag
 on refragmented packets
To: parri.andrea@gmail.com
Cc: bernhard.thaler@wvnet.at, bridge@lists.linux.dev, coreteam@netfilter.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, fw@strlen.de, 
	horms@kernel.org, idosch@nvidia.com, Jakub Kicinski <kuba@kernel.org>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, pablo@netfilter.org, 
	phil@nwl.cc, razor@blackwall.org, stable@vger.kernel.org
X-Mimecast-Spam-Score: 1
X-Mimecast-MFC-PROC-ID: Aj-9r8eHimjN3ssjdQ0IYnk81--XCZb5_zrsDeo1pkw_1796424965
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Hey all,

I wanted to provide further justification and testing feedback for this
patch.

This has been tested in an environment facing issues with packets > 1473
bytes.

Prior to this potential commit, when bridge-nf-call-iptables=1 and
net.bridge.bridge-nf-filter-vlan-tagged=1 are set, the first returning
fragment was untagged, while subsequent fragments contained an 802.1Q
tag.

Since the IPv4 fragments are forwarded through an untagged bridge port,
they must be transmitted without 802.1Q tags so the destination
namespace can successfully reassemble the packets.

This proposed commit solves that issue and we observed no issues during
testing with this change.

Tested-by: Thomas Walsh <thwalsh@redhat.com>
