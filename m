Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396950;
	b=XXaXYVhExNzofTDXF49Uj9XB8TTS5tbflrXThCNSNqKrwCgVeOTyMVoJ65+oI1eRCcWb
	 C6QvoHCUX0NGRwYQpPhER8WOb8O5KPFVAFhHVkIF4ZA02x+IpnbZfwI/sYoh9OY4H+lnw
	 AWggpWE3DZP0JcZ3ozsSGuiHQQCo34lWfL4+MVkKZyWliAuW+SsSBXakpRQrVrg7F6GP1
	 vU8uK8gJn2L/Rcv2hMrCuTtLsnpgem3x15CNLxb+mDFOyhGBzWZu0uGEb8iwQ13Dfa77a
	 Zc7zRxeOvrFc1dtatcd/Ox7tdmrYy6z3tMzFsVMePzaWCG8U0SGxOjozS4JsFzF0mwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396950;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=soywODAmlX9+1Y5ReYu4+jUjWi1fG1aZWbmFZ+qEZ/o=;
	b=dBTtDR9t/++Wh/FQmaz1OsV9BL6mefArT/qQoZbGsrK1Gxh7TTPdX7ITjhn/Hk+pRAwb
	 Cr9Q8gnsWugIpXt32jwtHy3IV/3BZRhwIA2mFwGhOYnYWNm3NJu8wVAuZh3PCWgQD/fpa
	 581PgWoJbsi2mZouDUh/Q4PvATxs69l8RsjcjaLKsM1j9rfp4p6bYu4OrAkMKCYKtTC7J
	 e65uxAXLZ1A1zhJn1l3LY4/XiDtANirt541JseR6O4ywg/0+x6B5fhx8m+SIMcnY4lIm/
	 1AS0tWy10D35wDgTl0ofJS9Y67YuOK8h4E5iccCAHVMzPqb6b3IIlxQx32sKX8rcTXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=LGbZO0F+;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3642606A31A
	for <sashiko@lists.linux.dev>; Sun, 27 Dec 2026 18:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3642606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=LGbZO0F+
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A8D1B40E01E1;
	Sun, 27 Dec 2026 18:42:20 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 8ZiZqGPUB-1H; Sun, 27 Dec 2026 18:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798396936; bh=soywODAmlX9+1Y5ReYu4+jUjWi1fG1aZWbmFZ+qEZ/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LGbZO0F+AHbBQ9FuQJamozmV6WHJ3OVqeXl4yOVn07C0rU4mLN3lSfFRjYEzkJaby
	 9R6f6c6u+TTFRD0GyNdKKtj/eRg0FeDX1U7T8fQOM548TNB2VMse9bibtQvtJgr6af
	 dBGVzHIIWRTZI2mURZFH22IQTsUZz8OTnqd42xwpBFySt6+3YmNb7xGqDd3j1HFhO3
	 6OvWosjM8lGZO7KrgF2JXJTTO1A2xKePtfdffFmAJfNA4yu96m5llaNJg8ZmnygGpW
	 hNT9+n6Ql9Ytb7zZBjiOiBnyDZAuRsXzS64vTaJA4wr/QS/sibOSejUmZntyHxvpNh
	 p9Rz1pBPDZI5W8VmoXONRyCd8RjlStCUfZ3nqDboEHYCI9MsWpP3i+VbvKjUZGdQ/l
	 fqme+PasdoeIr0rCii9AeYwBZ32oSY4l8phQV4xmiLeL5TJPqrgeraqyLEsRj9Zm3L
	 hWV474vburv/73cHIDrz6eqdRa9aaNJzDc9lAj3S1S+EdgVOff9dxJIFffWRgcExAu
	 KtLPf61cNrcix4hK4x6g1w9fMrvwoWEQC3vj4+mNFU9itLxyybX7bGhDTZrCVwlJ0u
	 rZeWSnQcko0PsFD22mJ4VxtLDWwD9IULMjd2eQQp+r8LEjhtY2cNE+2CaaiaozdjKs
	 lMsxbkhEUMw/j/T4kKFoGms8=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E03D940E0149;
	Sun, 27 Dec 2026 18:42:12 +0000 (UTC)
Date: Sun, 27 Dec 2026 10:42:09 -0800
From: Borislav Petkov <bp@alien8.de>
To: Roman Gushchin <roman.gushchin@linux.dev>
Cc: sashiko@lists.linux.dev, x86-ML <x86@kernel.org>
Subject: Re: Add x86@kernel.org to Sashiko tracking
Message-ID: <20261227184209.GAazFcARij7rpfb8k4@fat_crate.local>
References: <20261226210720.GBazAsiFfbE75LiXiT@fat_crate.local>
 <8C06FC0A-CF3D-4FF4-ACC6-E3205653EDF9@linux.dev>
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
In-Reply-To: <8C06FC0A-CF3D-4FF4-ACC6-E3205653EDF9@linux.dev>

On Sun, Dec 27, 2026 at 10:17:43AM -0800, Roman Gushchin wrote:
> Of course! And yes, all reviews are deduplicated by Message-ID.
> It will be enabled soon.

Thanks man, much appreciated!

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
