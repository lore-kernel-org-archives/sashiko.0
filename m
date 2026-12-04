Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388013;
	b=kxE/xPh7PskxWzzfn+3cGA/LezmzLyqfEfyscjNWyUMsi/vv9xQul3KR7wAAuY7wTEYQ
	 NSpwF0WjWt1JbJi70TKRsaheRCL/5usZQflT6BiHqmcMqnALii9t6VcppBKRylcIeKcwv
	 X7TYU0WfmzgSQipYLoMUZfgY1BE69lX5aN8ZYTD7SVGMxx56VWMLXmBcIuu0e3mQz7Ltg
	 xU2rC5AWntr9lYHMmQLa4LrmDF9Zj683NIQdPg6VSuKk+bR61ys1U3GMWa0Xm/k/FSyPC
	 sAQK6uOWjfDVpLDIBgB4c9poC+MumVy3g2ppmS1qp/dD6O3zeDmzcTDUh/tpIInLsIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388013;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+fpGxRiJxV2dc5rucfiIhTxzctvZuhZGfCgY0ZYQUok=;
	b=Z7ESzwaEpnYrXIBpipciWyD3SX79aTFrbfwm5XBc22ARGc/VO6ta2cn/EO0Qk1Obkpie
	 z3r9vuAwQ+b/Dzq8/ltJvYDPs3ugHphJq/fO81bcSIsAvdwpDmOqzanHr29CtdN3pJ0VA
	 gPTlikuVyTVSlQ3k56NAh+VwCq78TxGuyA1pAVj/7QfBc2dc/1Xm15NCngIjtd314++ku
	 Za0CKnRrmWaU3/eeB47v7vJ9Q5DxGMpkScHF4V6Cwi16Zy0vj4oGMJKYPLyaPWVrGfGni
	 dyFxNgYtX9pU6qIn9DfZUPFtsW/B9gGhevmBU3IHvT5NeN9sB94SLGzwCttWohzXmrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6QqHYgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC78F606A322
	for <sashiko@lists.linux.dev>; Fri,  4 Dec 2026 12:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6QqHYgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7F11F00939
	for <sashiko@lists.linux.dev>; Fri,  4 Dec 2026 12:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388013;
	bh=+fpGxRiJxV2dc5rucfiIhTxzctvZuhZGfCgY0ZYQUok=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=U6QqHYgI/qapTvoQkmRFIENBP+HaqnNFsXhdd85SA8GX/u5iQM9OHfuVucsWNcwS9
	 Pnlime6pCQL8uXWzXSjAFBflWYTTVrXQtbovlcimYRIp+OcTIf2oUwxHlgS+JjDZOX
	 LnFrNM7Uf7KhLPon5Qop4Tm4aTYsa5sJJ7wfqD2VPBoEehZ3l0X1oFHvClvg71AyVM
	 7fPmigp9NMNjQuJg/CpLT8aFAg4RZ3USk13quVxfAxsuQS2eprfam9VU2r4GSrRKSb
	 rdIa/Dq6FGQIxnPi4FjDa5MgkCBOPyztgQtcsfKt8qUtteK6NCQEuqsyrwrgyT5Cg0
	 AQmjZGPNTG49A==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c527613a723so576666b.1
        for <sashiko@lists.linux.dev>; Fri, 04 Dec 2026 04:40:13 -0800 (PST)
X-Gm-Message-State: APuU4Z/UU7vzYtTPXiT4iXBV//s6qz2KrSaXfodr/a4KGirP//1dwioS
	NIW6i0wNYG0Lqr2uxg5QZgLz1cA8oJNcTXVWPfcrerLNBYY5AwnfX958a9y6rd6aVmVknZ9OQao
	qobm88uOmnDbe59+d+39GUECcbuOmj8g=
X-Received: by 2002:a17:907:d1e:b0:c29:5d41:dfe8 with SMTP id
 a640c23a62f3a-c52624ceab2mr134270666b.43.1796388012234; Fri, 04 Dec 2026
 04:40:12 -0800 (PST)
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAKYAXd8fRTPDB=zyMk9sa5dCPveKsOkLWVTTySwjLzupq+jSPg@mail.gmail.com>
 <7ia4zeulg9hv.fsf@castle.c.googlers.com>
In-Reply-To: <7ia4zeulg9hv.fsf@castle.c.googlers.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 21:39:59 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8HQJCftiY-ipZet3d4hsjDb3mKhbFNno3Gh8p5j_vu2A@mail.gmail.com>
X-Gm-Features: Aa3M54o07o3WFqYWb5Nic7DFMjRfGL_QI1Zr4CiL0Sp9WTtek1Ie6X1FnF6Kvdc
Message-ID: <CAKYAXd8HQJCftiY-ipZet3d4hsjDb3mKhbFNno3Gh8p5j_vu2A@mail.gmail.com>
Subject: Re: Request for Sashiko Reviews of NTFS and exFAT Mailing List Patches
To: Roman Gushchin <roman.gushchin@linux.dev>
Cc: sashiko@lists.linux.dev, Hyunchul Lee <hyc.lee@gmail.com>, 
	Baolin Liu <liubaolin12138@163.com>, Baolin Liu <liubaolin@kylinos.cn>, 
	Sungjong Seo <sj1557.seo@samsung.com>, "Yuezhang.Mo" <Yuezhang.Mo@sony.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:44=E2=80=AFAM Roman Gushchin <roman.gushchin@linux=
.dev> wrote:
>
> Namjae Jeon <linkinjeon@kernel.org> writes:
>
> > Hi Roman,
> >
> > Could you please enable Sashiko reviews for patches submitted to the
> > NTFS and exFAT mailing lists?
> >
> > exfat@lists.linux.dev
> > ntfs@lists.linux.dev
> >
> > It would be helpful to receive a review report by email for each patch
> > series, including any issues Sashiko identifies. Please let me know if
> > you need any more information.
>
> Sure, done. Will roll it out tomorrow.
Thank you!

>
> Thanks
> >
> > Thanks!
