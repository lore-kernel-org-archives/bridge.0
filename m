Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585723;
	b=E6OqL8MUbxxuN2nu+jP6iLDc2t79P5O2pMv0+28cJsTCV1pZqTJ5N0JVXpxnnZbtU/jY
	 x2RBk1DbpoKHvOdh1ir917nYyWmuIHO2dl7+i/yrLofMrLhv4dsUFZANULUJZE9SixutQ
	 vUV9iZtFpb2Dlsk71gUI4HmVCwPFyZ+wWpt8fTeseFFnzFd6zAs9rRdY+lS5RKybaUexT
	 zOFGeQZ29V1BZDeE+Zg4IWQWJjPVULL9ghKg0xmeX9mqjc3Fc2abXGPT0PJwigzxz00N9
	 FQW/DKNouRUzY/HU82Si/+G7XTmo7yKsem0uWdbgmqknGnixWserIXwKmOhBp/cQO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585723;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=RJ+gNJLpOK5rCoYGvK2bumoi1zPSl+hZ9ADn8x/kUms=;
	b=w2aCWUR5LA7wQjBh2zq0DzCzM3hGeQrKbdndIULI/dWTj41irmFZ0LBxPGJ8B4udBkaz
	 BtNQBiu/ttr8yHgIqwAgS1cT2gpXrgtRPsG56XGY53xPLtDl09L7/83ScJJsQwaoXjUp5
	 oRADaof7r4LshVrxAzmK9bYZ/Kz/bf3UReEaoZFePwshRSn1tC2l7EmjWtqAzopB5Vqgk
	 qMqMYO2fFdaI4qsUVYsXgv7TQkAHfaXIGhIe9XG/GKve5yyYn2CSaOm9L+iUUp0OqTsph
	 pW/cjztD4tCRpPGh40Hnde2YrY1XrfcNWsMMS4kJ9dpjAAjlLxv7/KBAFZcX3TZgKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Iu6u8fRm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC75B606A334
	for <bridge@lists.linux.dev>; Sun,  6 Dec 2026 19:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC75B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Iu6u8fRm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796585722;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RJ+gNJLpOK5rCoYGvK2bumoi1zPSl+hZ9ADn8x/kUms=;
	b=Iu6u8fRmhiOfVuH9PJijjbpJvveNl3hE2CvQaEYzzoPITksrluLNW6FbWGm2WnKcIuZCFX
	95EINpgC1iEy1dsJS2Qx8nVbta4zCxdsTyLo8NJUFKjoQ/LnysR3/FJV6tIKL0aqtvtTA3
	HUBzNPKwPt4stYwNhqVYiSZU+z8Vgxc=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-664-rL_GtSbwPMOjzjuBH9JIFw-1; Sun,
 6 Dec 2026 19:35:15 +0000
X-MC-Unique: rL_GtSbwPMOjzjuBH9JIFw-1
X-Mimecast-MFC-AGG-ID: rL_GtSbwPMOjzjuBH9JIFw_1796585713
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 37CB01954198;
	Sun,  6 Dec 2026 19:35:12 +0000 (UTC)
Received: from tokka.mynetworksettings.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 366DD1955F05;
	Sun,  6 Dec 2026 19:35:08 +0000 (UTC)
From: Thomas Walsh <thwalsh@redhat.com>
To: parri.andrea@gmail.com
Cc: bernhard.thaler@wvnet.at,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@google.com,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	stable@vger.kernel.org
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag on refragmented packets
Date: Sun,  6 Dec 2026 14:35:04 -0500
Message-ID: <20261206193504.256703-1-thwalsh@redhat.com>
In-Reply-To: <20261004212429.3648-3-parri.andrea@gmail.com>
References: <20261004212429.3648-3-parri.andrea@gmail.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: W2LRYgDW_NMOYz3S3By9GpRro_FW7LfkMpdnACWU5C8_1796585713
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Hey all,

Apologies for the duplicate reply; I didn't realize my previous reply 
accidentally broke threading, so I am resending it properly attached to 
this thread.

I wanted to provide further justification and testing feedback for this
patch.

This has been tested in an environment facing issues with packets > 1473 
bytes.

Prior to this potential commit, when bridge-nf-call-iptables=1 and 
bridge-nf-filter-vlan-tagged=1 are set, the first returning fragment 
was untagged, while subsequent fragments contained an 802.1Q tag.

Since the IPv4 fragments are forwarded through an untagged bridge port, 
they must be transmitted without an 802.1Q tag so the destination 
namespace can successfully reassemble the packet(s).

This proposed commit solves that issue and we observed no issues during 
testing with this change.

Tested-by: Thomas Walsh <thwalsh@redhat.com>

