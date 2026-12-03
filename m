Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256368;
	b=EeSPiGMS5MC/oZTKt3JCh4BWnWYzDFGxWlwrdbLdRQjVL7USkqlsqYkhZ2BmkoLx8eij
	 ZiGQSoysRrAKb5fC6KgoLKngNoMKUC3UJ62t/SECM5hbvxPUkvS0Ll0888/ngZHJEZ5YI
	 AOt+mBcnDzlq9FprFFG4vPvn0dPYv6Ib6qU/oI3b61lUIjQvrNTGHpqbDvsf1EW1u49y1
	 4Mos9vreFA7OZi0YgNf+e/L9QSUtVuKw1At4crotAkrZU7ufxZzs2EhJol7f72j8i+r+z
	 y2kYiXtwYkZjC9m1/dhGdIRa0DqcJa2mI6qQxqw8fWVDg67NdeTV91D3IA+3jDEXtSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256368;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2i0J0wYMgQ0y1qTAX0nZISsJ2Nbzf8q8ZRTBbnyXMTo=;
	b=PZKs2Ehlr4Ib23CIyBdFRDgTi69Ta56rJ5tMkDA4xrPCau1doZKL6LxYOXFt+u/kf1M1
	 jmfoNyWK2en945CD3pxjciRbayijUHm2F3LVr35DAiMv5s0I5OTrtHqI17TdqtoVttnxv
	 OebqRIpjoZ/i1CcTqpQUQY8MRS4JE1rUm3ybguaZJwevT3pQ30Bwh3+Fsh4ix5wawYdHX
	 86i3NYwfGN9i4hIKnqRntVrU7ye+nVSym1B2jFn0Fr49tHyAV9Mpc5y2bliWoKcS0KvMG
	 plF3S7x9xv4KZSC3hYwas/JZLmLNSEMrYOnoA9Qfznn0dLkI+KgVfDNj3eMRIeOvt0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlZAGyG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1074F606A683
	for <sashiko@lists.linux.dev>; Thu,  3 Dec 2026 00:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlZAGyG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718C91F00899
	for <sashiko@lists.linux.dev>; Thu,  3 Dec 2026 00:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796256367;
	bh=2i0J0wYMgQ0y1qTAX0nZISsJ2Nbzf8q8ZRTBbnyXMTo=;
	h=From:Date:Subject:To:Cc;
	b=QlZAGyG2xP7jcnoaOTmyZk+q1+yU/J4qkycTTPz4gZfgt10r3fDNSmlbvUEVhNp3t
	 yneiiOM0LVoX/i3hflqNI0LKyXEkYc5jjutwuwaDOrf6FRRxHstqH95pV2WyRM+ICO
	 u2wInLJxP7eJFd3D/G63pD1HOZCy8stE1PH2Tc9jiRcG0syB4ZUgixVOXl2QFrdb/j
	 NMhiVa08/AN8hxsHr2ouRM1GUKhHIiNQ/JznSZGC5jyujdwTRr+izIZhsvwGPHzpDD
	 bQ+LaE2HD7Jic3ye/NUwqw2s/F5bTKgl2RQmq0KVRjgSqRN2tL53LPgmDbhlxoiUo6
	 XdlXDzHuCVarg==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5126505cb3so1862496266b.0
        for <sashiko@lists.linux.dev>; Wed, 02 Dec 2026 16:06:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEK/C2kL4rGEOSgVGPgZwnBjEoW/s3InJ25257WkGx2TFDxq4qWuS8gj2xMmS/kyC/piCILlbCB@lists.linux.dev
X-Gm-Message-State: APuU4Z8DAyR++kvPbuhiHeCqVneN3zfB6++uqQV1dcBmFaRQJzPB32ea
	98hiDsKwax3wrBtq+fZNjA6p200uNNq7Zt9fF5qVJqwb+/E4sWAzEDV1esHcdOaia0fA/Rc8RcK
	429GpznxFXZibGUdqzGyqRV+tP1rRY/s=
X-Received: by 2002:a17:906:3b04:b0:c29:3c97:c994 with SMTP id
 a640c23a62f3a-c513ab47f35mr2615493366b.35.1796256366152; Wed, 02 Dec 2026
 16:06:06 -0800 (PST)
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 09:05:54 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8fRTPDB=zyMk9sa5dCPveKsOkLWVTTySwjLzupq+jSPg@mail.gmail.com>
X-Gm-Features: Aa3M54q_w0s9JfQm6bFPXetusBg-CGyZzUxrC0lIGvd7hEUVwOa3Br7NCX-pS4g
Message-ID: <CAKYAXd8fRTPDB=zyMk9sa5dCPveKsOkLWVTTySwjLzupq+jSPg@mail.gmail.com>
Subject: Request for Sashiko Reviews of NTFS and exFAT Mailing List Patches
To: Roman Gushchin <roman.gushchin@linux.dev>, sashiko@lists.linux.dev
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, 
	Baolin Liu <liubaolin@kylinos.cn>, Sungjong Seo <sj1557.seo@samsung.com>, 
	"Yuezhang.Mo" <Yuezhang.Mo@sony.com>
Content-Type: text/plain; charset="UTF-8"

Hi Roman,

Could you please enable Sashiko reviews for patches submitted to the
NTFS and exFAT mailing lists?

exfat@lists.linux.dev
ntfs@lists.linux.dev

It would be helpful to receive a review report by email for each patch
series, including any issues Sashiko identifies. Please let me know if
you need any more information.

Thanks!
