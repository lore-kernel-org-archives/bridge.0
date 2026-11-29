Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926829;
	b=U+g4zmbNXINcARNihHg/C/S+jdgKzR5XfqGWdIWSqaXakkNxYhJidi/HLD7dID6eTsgB
	 iX5T1XxyBc34Ui6lwP4GVN2UEryHCmCuQRr5nSX8wVnZB/yGbjhu8wObYyzQV8V5rdNcj
	 E+xU8um5ZZv1ZG/RBvgIqIfrJZjwnO+Ry2kVZUwEPNyyL87dEXlRTEIx9lCuoUPDtFQMN
	 sBTFNr7cqTUHJw6vOJW3iOCpccsfjh83jgdBAt//a7Oj7OIruKAqgpd4U6gbs9no3nKZ5
	 FgipqzakaRJMrZJ4T7k7rED2k6cDOQfT/ej2bQGXjRXu16dek++69+IU8BE0YlEawRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926829;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=NG4gtxa5P5y0zt8fPZZ9kKWqvrtPgqo/0fiTjnGosxk=;
	b=3EOC6ye7s4V2TKkTSNRfQx8HQUS54wXqfiDhL3rg5lIiMNuYBFRPuvSYCgyWXI7gKQ0r
	 IqxFaK76O5tcSY+DofKDJ4NhKRgnRyRHK/ZsEWsBd0133Pk6w5vHObRvQwUVcgyBNjciL
	 PgyqpMRBqMrIQszpv3ckWymyaYiIXN/ts0a2z3kYlBFebU7rC3XJRCdpvN3KWgDhJJA7P
	 vV3GyJrFFYTH31yHASv180jqQyR/0MA+V7YcA2PgEi4TarxDmL/P19IBU3Pkxa82xoj9q
	 V7vLJEq5HxKCi8iAdgPtryGs+lcAptuS8tmb/3Gp+1BlpKFgs6Ota0ThygKzbZYCteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AD2606A324
	for <bridge@lists.linux.dev>; Sun, 29 Nov 2026 04:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AD2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c467e19391so12807690b6e.3
        for <bridge@lists.linux.dev>; Sat, 28 Nov 2026 20:33:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926828; x=1796531628;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NG4gtxa5P5y0zt8fPZZ9kKWqvrtPgqo/0fiTjnGosxk=;
        b=C6tZRDdVDWE1GuhAOAzdJUVuZA5bh8D4Id3LZy9CpOBgZsT297QZhMjkkco4hKZ6BZ
         y7nx6QMsrlK0zBDVdTkGUmlYjXh6tJiplSUBBggXrQljGekwBJxWyc5nYO6/2ezN2QrO
         Tr9UT17dVQmgZWQbXpKL0nytnpXlRa0u5ODrcJGqearxkOjhMzS6mG+uVTVvPJaaRmd0
         RKdIQyuJpJfNu9Z6JIDgmhBSDhU5pfBUJtM12/vRO+RN1ljbuwYAAXu3LoCqwYGVNspJ
         vKtEFwYU7SbsUIUGRkxEUyQKeVXt6eg2VuFEVJxykUny4UD3dm8dysFa9XmFaTe7CMZ8
         IUdg==
X-Gm-Message-State: APuU4Z8Ln1OYGN58cgXT5KRqBlb2dqBS1mxKRzyJsbQTeoadjDMgJ6Hb
	4IE4AZz122oyBIkQPx8eAvlL3e6y+QPjgq/NFyfTlGegzOYY29nmbElMbuzzINGVVPgk/9KlJKc
	V/AXz2L+vrsikP5bCrm60wnChvZDytdh9e/nMLUyMlmUqyKEkm13mWa7rFx4=
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2391:b0:4f4:3790:660b with SMTP id
 5614622812f47-57a0a60d67amr29849253b6e.29.1795926828456; Sat, 28 Nov 2026
 20:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 20:33:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0bab2c.218a765f.b2f5d.01e3.GAE@google.com>
Subject: [syzbot] Monthly bridge report (Nov 2026)
From: syzbot <syzbot+list086aad87cc7c2e9225e3@syzkaller.appspotmail.com>
To: bridge@lists.linux.dev, idosch@nvidia.com, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, razor@blackwall.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bridge maintainers/developers,

This is a 31-day syzbot report for the bridge subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bridge

During the period, 0 new issues were detected and 0 were fixed.
In total, 5 issues are still open and 47 have already been fixed.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 10      Yes   WARNING in nf_ct_bridge_post
                  https://syzkaller.appspot.com/bug?extid=a8ba738fe2db6b4bb27f
<2> 206     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
<3> 7       Yes   INFO: task hung in br_ioctl_stub (2)
                  https://syzkaller.appspot.com/bug?extid=6bdeba54c73aa6a6219d

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
