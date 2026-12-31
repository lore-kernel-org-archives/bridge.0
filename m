Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749647;
	b=bA4Ln77BRjWV38ob93L8zcLT3Wk8Mk4PUBbx16QN00AsbBTiiXJORNZRx2vTOCrHeRY9
	 mitCoFkDx7iEAfqgYLWUsBTxYYYsR38ZjoAZVYEZfl8FZu0LLxFP79uaoageI4jgqqPsL
	 +cr1B5nRaNyMGcqBmWUhy1ioKwwBKLNOTbNOxgWyQHOgM0PO3qLwqICgYZ/TIodBIHuMQ
	 Sq6LH6bjq5Mwy2a2RxfyVXUrAAuC/w+ObWyud8dYLqhdjfq7pcXXzWbxaxUMutzTQHqp2
	 9uJl4LBR7TSCURKMXoenqYLlvYJjYHglVz5a1VcXAFyms3HRI7FgLT1/pgM9imVuRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
	b=H33T1yz22qGcskA3BkkCG3D1K/XAaAoTUQb2gMjUG9sA/yMm3KXm4INd4sU4zLQQdFsB
	 qVr0JAfcPxpjpSTdd7J0N5/0KMtctw2DkRwkftq8X83fq/AflvnSmMWft8WkOmsSixnlV
	 TQMaO1D3CLVBWRgpjlfadAVsUbEvAPtHVH0Qz2a2BWySZ7S6GZVTEHu92vsosMgtS6oJd
	 eb2tpkVyMN6W3MyCqAAcZu7NSEAfMhQqAZAyl5NGMBYKoNXXf58DCer0/Z3eS0eGn8Upm
	 e0dFouMxTA8xbAeYWvZBbwmXbWTOdWVkcX2hONimbBhNp3SmLf4hYHRK0/+YOV/rfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=h4qAx9qq;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267AC606A684
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 20:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 267AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=h4qAx9qq
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so26590505e9.2
        for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 12:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798749645; x=1799354445; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
        b=h4qAx9qquAqIbuuWhb2a40AJhN8mHWAASpnjEx2oa5Q3OmgyrNFlaQe08eeKa8PcLx
         io/EeD8ojtcJQ9vBDs6CJsX+IHyvNDs4qc20psUbMM6eQ4p3X23nMaE1pCZl6K/OcZ2N
         GBSTlGy2WbVWe3HErCONBx4CoYXINBLn4XOPqEWcE5zkyrStNJPVVPATaOCXVVMqRKfq
         4SCjIVcOhaCQ86lSXDQ0gs5nmUs0+L9y6aU6XhdhXvZhcANtbRzCrqkiuDirGVybr2N5
         oONvXoBxvNQmYYnUem5zuQDZyjzeCn4RA5b572Ptap18lhZGZHzPjEnAr7X+8xHrg/Ja
         gbOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749645; x=1799354445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
        b=gQ4aoEEztfd/HJu/RTyVHnhyDT6Mw6r/emFNRuBgkbe5mPBpwZ799w9edS8Ydsb63e
         h6aFFiwksjlcG5aNc4Ow1M5Qa2S+KK+Rin5DNewM/R2/W8RV617E8I0AsiQyHVn4lUFr
         D8hV8IOwq1Fx0q2Oy4r3a6f7xXh1ZQjp7YrqrynQetqpTRzQeaibaynceojXoiEgzdgm
         QrmKvq/v12QuhiNirgpOuuj/KlUQgFXxFfZ/repX7BYbGkEC3sjCsub9vpYISexVn7q3
         52HSq/Jy1asH+q7ticJ1sP7dil6ZSLugaIP847NePImEyQDVyvJ1c8lb4+3roR7qEIxx
         DPlw==
X-Forwarded-Encrypted: i=1; AL+hErHSxZj6nC/ai+JhCfcuuz1hFA7QoZDhK5dfYJ/pZwXjD0kzq0IAnVr+DCOf5fAV57EcqSbNNTk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEJY3FpoldtdTtB0zkYpQ8IUbZAijNBtBA3J4kpDmjA+hyfdeta
	LU8hAxDH7LrxjuT9YGybptEYxMElRFDz4H56OpINEw/yy/taVROervhFrGi18fCmBqE=
X-Gm-Gg: AZFdTZfVbklTQJXFlgBgGsa8SBNlZ4ifRay5k9WBXXRCQd9eyMCC+MZYN/7csiOg4cH
	jEA0xk/7IOsDZPw2SlZiZndI6nfFIkMM/nCeLQ7OiDTz1axcz/oBEAs98K/e/AKwtK3XbxQQPuO
	L4+5E8UxM1jXLUtMVS4HD/BptljJVkyqC5QhRFyUL25/9sH1oKCVnoODKnE4d35NJowSddbz52g
	kV+7JPwBqOmzxaotOZYffza74/0LMytQQicTEOx8AS5t2fB61HN2bOX1ZHsoc737N4RTdCEEAeh
	9gjwSj/BGeHPjEfIBVX6kUS+PjAmSpNKcfby8YHfH8wQsFDjlSioSzeCjbJkkTUgklxz73qUQEv
	faPDhF7eaERUCw+1uZ5+2kr9IRiavGYOhBxnDXmtH6Wv9Oz280mbY/u4Vfk120MpfG+bLH9qNkG
	ZdDd51l0o9ye9FmuKVy8qqkEy7rUBfzrL+Ul1452681w2I1K9O25+tjl+wFv2Rv6qYvkixxfnzU
	YNEPWaltu1P4ngiF44+7ro6LcsybECSadhSGhFjCNcXih+esIANxUpcMxraLal1Pbl9vP0nYyLd
	tBY+bYC7vmumU+PLpgdUEALpauR4pCRY//I4LePvrET4KI/OKts0DJs=
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr480945485e9.28.1798749645147;
        Thu, 31 Dec 2026 12:40:45 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm600930165e9.0.2026.12.31.12.40.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 12:40:44 -0800 (PST)
Message-ID: <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
Date: Thu, 31 Dec 2026 22:40:31 +0200
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before
 forwarding
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 bridge@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
 <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 18:43, Nima Shirzady wrote:
> On Thu, Dec 31, 2026 at 7:34 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> No, this is *NOT* a bridge bug! Sprinkling these orphans in various
>> drivers is absolutely the wrong thing to do. BPF sk code has no place
>> in the bridge whatsoever, this must be fixed at the root of the
>> problem, go and fix it in bpf_sk_assign. You can check my bpf sk
>> reference patchset, it can be augmented to fix this too.
> 
> Ok, the root fix belongs in bpf_sk_assign, not in the bridge. I'll drop
> this patch, and I won't send the OvS/macvlan/nft ones either.
> I'll read your sk reference series. Do you want me to try extending it
> to cover this case, or are you handling the root fix there?
> I have a KASAN reproducer for the bridge case. I can test your series
> against it.

Feel free to take it over and finish it. I'm between multi-user XDP, covid & flu right now, so
my hands are full. :) In case you don't want to, I'll pick it up later, but it will take me some time
to finish my current tasks. Note that you might have to go with a simpler approach and always
take a ref in the beginning. Also there are many special cases (e.g. GRO clearing skb->sk) that
need to be carefully taken care of.
Please let me know how you'd like to proceed.

Cheers,
 Nik

