Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866649;
	b=iaiZI5SNqTyFiiahySz0o1SV6Zmm2wkyQK/ukcRlKaPJWC93DpgfJLPFXMwWSHG3v7YN
	 aOe36Nb7+clJJo1R0a24GvslmI+TEZp7SNkmeZV6n6zhkR/E5gBetm8cpOEHoNG4/OTdu
	 wIt6Zt+CarErt5EM7qX/A5TYgGwvNRW996Zmj0ImUyxIRXq1RlCbq2038Z8dz+cdFTH3s
	 vFmi3rQtgmAHqCl3+O8KWIcdQiFVsYCrtQQmG88tqGyaufpdVVShhiCyinR/1INEpWHm2
	 HkqFw18wDv9cebIsoyyfD32NHhyXkBjSzjU/5YHfpCiB+fYUlD9MlJN04TVfMREgFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=F4rKdyNV+IBoaCceRw5JkQj3Lbc97Sp1AHzzTL7dg9g=;
	b=fsQcxyq/04gy5nGS/m0KRITeqFk22q90+3tnKogx/1NsrybDk4dOSEUxp6QrMLJSS2nA
	 pFkZLXiHXSHJSItGVKR5/G00UmywMgb7XJpw0s4XPAYAAx2wvOZZ122gJXFgA4cKnlzC6
	 0ZC5wPIDMoLPRPYgJJaJw0FDStodkY7jl3Ng2hJE1qvVm9xu9PT0nhipKWKu1cgpp2yeO
	 q5Bel1Oa2NzHTDTf4vopSpFZ7IyC/Bpnuy2+6tXTMj9ClWVz1bXxljPai1HXfXQCXprH5
	 wsuZOUJwPEXSrU1YsEtqY3UkXz7RWwGIuBKLNhf+AIuglohtjtH21WcnU2dLOKYZ3VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b="qhzJdkC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350DE606A31A
	for <sashiko@lists.linux.dev>; Thu, 10 Dec 2026 01:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=qhzJdkC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C8B1F0092B;
	Thu, 10 Dec 2026 01:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796866648; bh=F4rKdyNV+IBoaCceRw5JkQj3Lbc97Sp1AHzzTL7dg9g=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=qhzJdkC/vP6IKEdXVwloll8g3CjBVPiPsbs3i2aMvBqNyvY0EpRHWrF7JanLG516n
	 h1XwO8OTWlZTXwZI+LiArdR8zUo4B4Om+4mvqWK2dO6hNRN2rfXNLV9A4i+30BGF2s
	 vyaA7sutnqTqBcdzhgTA4G6EnsCpZHenlNh8SqtE=
From: Roman Gushchin <roman.gushchin@linux.dev>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>,  Roman Gushchin
 <roman.gushchin@linux.dev>,  sashiko@lists.linux.dev
Subject: Re: request to subscribe linux-nvme
In-Reply-To: <20261204081420.GA16447@lst.de> (Christoph Hellwig's message of
	"Fri, 4 Dec 2026 09:14:20 +0100")
References: <as5G7HWh3TovdMOq@kbusch-mbp>
	<7ia4h5ip8teq.fsf@castle.c.googlers.com> <as6CeWap_6TyitY4@kbusch-mbp>
	<20261204081420.GA16447@lst.de>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 10 Dec 2026 01:37:28 +0000
Message-ID: <7ia4wlphapbb.fsf@castle.c.googlers.com>
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Christoph Hellwig <hch@lst.de> writes:

> We get a relatively high amount of "does not apply" for nvme.
> This seems beause Sashiko doesn't try to apply the patches to the
> actual nvme branches (nvme-<ver>, where <ver> is the current
> and next merge window, but instead tries the not relevant and
> very out of data master branch instead.  So it looks like we'll need
> to update the configuration somehow.

Must be fixed now.

Thanks

>
> On Tue, Oct 13, 2026 at 01:11:53PM -0600, Keith Busch wrote:
>> On Tue, Oct 13, 2026 at 04:19:41PM +0000, Roman Gushchin wrote:
>> > Keith Busch <kbusch@kernel.org> writes:
>> > 
>> > > Hi,
>> > >
>> > > Christoph and I maintain the linux-nvme driver and we would like to
>> > > subscribe our mailing list to the sashiko review system. Our mailing
>> > > list can be found on lore here:
>> > >
>> > >   https://lore.kernel.org/linux-nvme/
>> > 
>> > Sure, added, will roll out later today. Do you want email delivery or
>> > just web ui?
>> 
>> Thanks! Let's start with the email delivery enabled. If it's too much,
>> maybe we can change it later, but I'm okay with seeing emails for now.
> ---end quoted text---
