Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319253;
	b=tEtqXLEVvgPgcAlW72RvQxq/4QYXR4S3SxD561s9m7DD3HO1CFsiHR8ULVKSFtEcfk01
	 wAHoGx+OOmXAmh0T4rpDU+KrHfLftCz9UkZetXfCPd717JDte3jUqxxou+PyOgHuPyQU8
	 FX1yabQyuKSjKTw22DfUzrVVdlyIyrVEj7QuJvWWTHCKQTQcdJcMLYD8trr2bcjpT7NM3
	 zdSlZXYuXORwNmT0SGn+D6oa3RlDoq20MVAyGXdOEEmzlyxuf8ro9ojc3LrZcv/QyGlmE
	 +QNnMGJg+PJ3qfP/ZD9L43SFbg22kwT6u4RLYikwM9O9LXSugxCTVcODHM8Eunx3Wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319253;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=01PIdjTGjkndpk7HTpQAWuXgkG3XzoNlxR/0oTuGPOs=;
	b=xTj2LrqPkjX5HoQ/zA1zUlkKbeMgf0xuU34lh9WcKaTx2Ps9zNfnTVCwVg/YLRGeGVQH
	 LgoYBsJNWhXZaYD4MMOJqQwMHuF6xPDys8tvqLRNtriak8uZJQfGTxzmVOIQ324iaob8j
	 q2XoJXtKpoLxs2YdqrwfvDbkrR6xmdVDBHjgRODZH2k+drnDStMP3wH6616O2IzxViiMM
	 +Zhare7zRMAgXjlXcm81ViZQnDx8KbaOBuKyzfkTtgAdO/n7rjw+Kej/jnT7THgj6OpQ6
	 o/2YGwLDIsLoJT93u6Hh8sL7l6hb5sHV67B8/jNQN2ZQOJW5DYUDoGVqwZcTGapuppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=CEPWcWDF;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DFD606A31A
	for <sashiko@lists.linux.dev>; Sat, 26 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=CEPWcWDF
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3653440E01E1;
	Sat, 26 Dec 2026 21:07:30 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id XrOlhYw4vYBy; Sat, 26 Dec 2026 21:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798319246; bh=01PIdjTGjkndpk7HTpQAWuXgkG3XzoNlxR/0oTuGPOs=;
	h=Date:From:To:Cc:Subject:From;
	b=CEPWcWDFLjlbcZjgLhxApmzI8Onhj/YCFBBxHS+7T2hr1H7jAHav4gr6iu8k3OyDJ
	 jUbjZS9KlFAuLMeOQoDc1kYAv8NIMsdcj34gKxG2Qo+aF1AEWG6UsXqB8AqhzaBpr5
	 Hbwf5oXxU4hrVJshKBOKdBfajTzj+u8ISttO2KDF6Jwhx9iX7rfLiNENBwNRkyweZe
	 Xx3kDVkI2BylMW/vYwX7RBs3hHRIMwbTzEvAVs9UljfKaYyL44H0kMm6HH1sbOHrkd
	 Fan/8djGpLuUohuxXb2F8ZO4D9PUXMBe6fF4idG4m28ARbwNXcIfE87HWoZQAFCXo/
	 OaWxuXBb4tVqxNmYKc3Gp8XGBf+u9Tx15pUFYArG+RYvnZPb5iyVe6f0T/035fCFIE
	 c5YXVluj06N5+WEjXzMlP/qkskDbM7bJ8XhattenwXhqUFJzQJ9BR5qeNs6CJKtrWT
	 XsOI/aw7XBgozbA0QnicsgSuhxjRXsSxXRfN+p8dJ4zCeY7KACiY7C/n8ly0JHAUsJ
	 9YVQcA5G7kWwGbE44JHkQYeQXJtw83Ds2HxMOiT5n2cCFUEqGnQwYidYJoUsM+ljk3
	 qfE6qTeReMUzfSp5sQGpWwswY9e3jn0zNSPtgZVnW8P+QTPy29kFeK7qkg9Hyw4aim
	 CGw7MYojz5Xs9/ShON93hOEE=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 17FB240E01B4;
	Sat, 26 Dec 2026 21:07:22 +0000 (UTC)
Date: Sat, 26 Dec 2026 13:07:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: sashiko@lists.linux.dev
Cc: Roman Gushchin <roman.gushchin@linux.dev>, x86-ML <x86@kernel.org>
Subject: Add x86@kernel.org to Sashiko tracking
Message-ID: <20261226210720.GBazAsiFfbE75LiXiT@fat_crate.local>
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hi folks,

we tip people do find receiving Sashiko reviews as replies via mail a much
useful feature and would like to request that for patches sent to x86@kernel.org.

However, that mailing alias (yeah, it is not a list) receives a loooot of crap
so subscribing it would only work, IMO, if you guys track patch review per
Message-ID and do not review a patch multiple times. Yeah, I think you do that
already and that is all fine but lemme ask to make sure first.

In any case, if possible, please send Sashiko review mails of patches sent to
x86@kernel.org too, pls.

Thanks a lot!

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
