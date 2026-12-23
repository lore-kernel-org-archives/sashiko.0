Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063586;
	b=prGbvMJvUerJvqtPddi9XZAnz0r0TJR7JI7ENwUP0AIhW5Vflasy1S8vNlzxgkui3d3U
	 GYgcJ/idFbhEa1vshWALYeDCTnDiiFWO83c3AbfbgCrsqO2rvdYtk3wWctaHxhm4Dt7pf
	 rudohUH0o9XSpO/E1L9zjURr2jFp+zQYhlq8BHgd2VLjdj5Q/3Av3VDX/TyBI/VPrrvXy
	 Txj8T51QGj8VTFwrj2ZWY2nabVJRM7/yIKwnZPrCb6ZyIwuIsAX8F0B0ExZ5GhmWC8oUe
	 RBYGPINkGBLU7WDFDL2EK5XIGV3t3NUHQQmLz8YHMqxr8c0i650aSkah/LLU3BQo9XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=YfqVhBCfEnq59POsr8s+DLUUrrI6DGBC/D+OS4rhAPI=;
	b=bnpQ9G+ocXyGU17nhi/bwinSocolQwlJ5GIEIecDAdgyIpd4c3dN1AZiIvJ3+x8CJr6K
	 dNCWu0J1nZ2WStfx0/o2zenms3ijbH4K/7kUWEDhPNQbMGxCDMPlsT3CyTwdRPcsC+5AD
	 NcYMDmRAt0frIxCZEfHZBZ8XuZPqWJNnxv2PB4wXltxCKIS2ZNxAuBSXPWPU0LgSHvY0s
	 NYktkTAlWq+QBcjq4fw4ploqQe3Um4teMxdRMUKnkBQkBDS2qQi/PwhnZV1htCZ/4x9vt
	 iXg+VFBPpKNuoW66hCY/o3pFZjJyh2wHPZ1nNnE/8hhqtDGEEHhkykG45OXncfu2Spg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AA15iA3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B831C606A31A
	for <sashiko@lists.linux.dev>; Wed, 23 Dec 2026 22:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AA15iA3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2681F000D9;
	Wed, 23 Dec 2026 22:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063586;
	bh=YfqVhBCfEnq59POsr8s+DLUUrrI6DGBC/D+OS4rhAPI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=AA15iA3caBwmGscSvc85UkI5A2N+8gyUzyWwnLwGN8Zz9SiQC50gzuGb5hPc3epc4
	 oBUQ4oyho09HWgkC9bOlF1XNv/B09OIgA2l0xmb6l2Ovxs4dN+AuujthGIBldzoir5
	 Z+bjT0UCen05k7/N7cGkS9ZjzAVwJfwSEvZ5J4uTFKV9toy6Bgti+q8XmNXEyxTEEy
	 aaVh9sfAnup8hh8ZRztDa7eXTE4gkHxntNGURUryvsO61KKmDMwyTMlUJiBKINu0vn
	 J51jg7mNLdHsQ349nvWAebazRcVZxj2/Dp0k0A+qZF/BWoqLc8vQfJqY8bb5Uz2h40
	 jUN7PjgkkP9gA==
From: Roman Gushchin <roman@kernel.org>
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>,  Namjae Jeon
 <linkinjeon@kernel.org>,  Roman Gushchin <roman.gushchin@linux.dev>,
  sashiko@lists.linux.dev
Subject: Re: Fwd: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
In-Reply-To: <39dc59c0-162c-4add-a9ab-fbfa3089a2e5@samba.org> (Stefan
	Metzmacher's message of "Fri, 11 Dec 2026 01:24:09 +0100")
References: <sashiko-outbox-245836@kernel.org>
	<90c481a1-9d53-4f2f-937d-c59121942673@samba.org>
	<4938508f8c4c862a43b0674a07c44123@manguebit.org>
	<7ia48q25ho2z.fsf@castle.c.googlers.com>
	<d85bfa62-ae92-427d-9f4d-b93e445612d9@samba.org>
	<7ia4o6atap7w.fsf@castle.c.googlers.com>
	<39dc59c0-162c-4add-a9ab-fbfa3089a2e5@samba.org>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 23 Dec 2026 22:06:25 +0000
Message-ID: <7ia4jykz7iu6.fsf@castle.c.googlers.com>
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

Stefan Metzmacher <metze@samba.org> writes:

Hi Stefan,

Applied, thank you. Will release soon.
Sorry for the late reply.

Thanks,
Roman

> Hi Roman,
>
> thanks a lot for granting me access to the CIFS and KSMBD bugs
> (2030875c69cf "project: grant metze@samba.org access to SMB client
> and server bugs"), I can see them now and select which subsystems
> are displayed.
>
> But I noticed a problem with the subsystem selection: if I select only
> "SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)"
> no bug is listed at all, although several bugs are attributed to it
> (together with CIFS or KSMBD). Selecting only CIFS or only KSMBD
> works, as does "Select All".
>
> With the help of Claude I looked at the code, and it seems the
> problem is the comma in the SMBDIRECT section title: the bug list
> in static/index.html sends the selected subsystems joined with ','
> and the server splits the subsystems parameter at each ',' again.
> So the SMBDIRECT title is split into "SMBDIRECT (RDMA Stream
> Transport with Read/Write-Offload" and "MS-SMBD)", which no bug has.
> This would affect every MAINTAINERS section with a comma in its title.
>
> The server code (in src/server.rs, where the subsystems parameter is
> parsed) seems to already accept a JSON array if the value starts with
> '[', so Claude proposed this change for the web UI:
>
> --- a/static/index.html
> +++ b/static/index.html
> @@ -2033,7 +2033,12 @@
>                          state.selectedSubsystems.size === state.bugSubsystemsList.length &&
>                          state.bugSubsystemsList.every(s => state.selectedSubsystems.has(s.name));
>                      if (!allSelected) {
> -                        url += `&subsystems=${encodeURIComponent(Array.from(state.selectedSubsystems).join(','))}`;
> +                        // A JSON array, as MAINTAINERS section titles
> +                        // may contain commas, e.g. "SMBDIRECT (RDMA
> +                        // Stream Transport with Read/Write-Offload,
> +                        // MS-SMBD)", which a comma-separated list
> +                        // would split.
> +                        url += `&subsystems=${encodeURIComponent(JSON.stringify(Array.from(state.selectedSubsystems)))}`;
>                      }
>                  } else if (state.bugSubsystem) {
>                      url += `&subsystem=${encodeURIComponent(state.bugSubsystem)}`;
>
> But I have no clue about Rust (and not much about the web UI), so I
> can't really judge whether this is correct or the right way to fix
> it, and it's not tested. Please treat it only as a hint where the
> problem might be.
>
> Thanks!
> metze
>
> Am 10.12.26 um 02:39 schrieb Roman Gushchin:
>> Stefan Metzmacher <metze@samba.org> writes:
>> 
>>> Hi Roman,
>>>
>>>>> Stefan Metzmacher <metze@samba.org> writes:
>>>>>
>>>>>> I'm wondering if linux-cifs should also have similar setting
>>>>>> for sashiko like linux-rdma. I find it useful to get the report
>>>>>> by mail, it also means it's obvious that a vN+1 posting is needed.
>>>>>> before starting to review.
>>>>>>
>>>>>> What do you think?
>>>>>
>>>>> Yes, I find it very useful, too.
>>>>>
>>>>> Roman, could you please set up
>>>>>
>>>>>           linux-cifs@vger.kernel.org
>>>>>
>>>>> to receive sashiko's review over email?
>>>> Sure, done. Will roll out it tomorrow.
>>>
>>> Thanks!
>>>
>>> So far I'm able to see bugs found by sashiko for the smbdirect code,
>>> most likely because I'm listed there as reviewer.
>>>
>>> Would it be possible that I can get access to the smb client and server bugs,
>>> while not listed on the specific MAINTAINERS sections
>>> (and I prefer to not being listed as reviewer there)
>>>
>>> If there's an easy have to archive that, it would be great,
>>> if not that's also fine.
>>>
>>> metze
>> Hello!
>> I can grant you access if there is an explicit ack from
>> corresponding
>> maintainers. Please, send an email with me and them in cc and ask them
>> to confirm.
>> Thank you!
