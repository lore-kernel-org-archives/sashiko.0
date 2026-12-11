Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948658;
	b=t4jYiYco5UyIHSQ2eFTFaGdByGqvlhPeuk/5sFZ8M673zVoehHD66FZA6LAGfFoAmDTo
	 PET+zoOhnHbZ1QsqgGprmm+sdzi7N+6yB3N3dMP+3DxdvnX1LczLCGFk4vUb3FsMTVa9c
	 zqKuZpfpu261N0mm3VSTtwepXvH/TwtifUw1UXMSmykKesqzG0ThG0w8DnaL53e896YBP
	 0u3TXBU5VW1oCfYfjghFz7Qk62WarNhPTEo70SsQdp7Ij/ebNFawbkkdIUyGgsBaXXbHN
	 LyWDofdsH/KVsIpMElM/Eme34uKhJAV2sXXTlzzPPWE+kdjwaRjHmZpAb80zgnCxT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948658;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=REAvbERrybHE5BkT9tte6VbMTAOroo1sCAXhpfjpRvk=;
	b=yPBHPHZXpV3m01Sc9fvXeKM0kn1cr8t3DHu9ryeOOLcSq7CxKISiq89QFDeW944Xo8af
	 EsNUv1Rd3R1tFISHaiTu7e/PGMI16/FrLrObRzEaJkWlgymBLiwk6GVoIevcIrtWVEuc6
	 5k1OZ+hnhgk82vYF0omN30T+wQT7wb3w7xXsmyhK0ZiXEvkh0gWF2czIRdNpumgg1oFUX
	 DRmthqjvEqcFdtFFEjKOuP+HWqde2d0e4xLGWmjhrco1ZtgWKTJVyxFZvImZq/SBMCth6
	 iha4yv1fHTcR7IB1mprCWSaIeSifOD9Kjbojk8uj7hN3ptKnz39yR9IngGw9zfI6Yig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=o79ErS3X;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B36606A31A
	for <sashiko@lists.linux.dev>; Fri, 11 Dec 2026 00:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=o79ErS3X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=REAvbERrybHE5BkT9tte6VbMTAOroo1sCAXhpfjpRvk=; b=o79ErS3XmPymyM6kpMoJdVuArv
	Ynz+TBuM1s5Y7doRdrREimdNVBLNIBPqDt9csFi/BI3pVKaw4KIC+fdhOX7yq52UpSScPmpjwPc1w
	Tv8aDpiGbtr5w9qQZpeCQJl2eTyg5CXSrHJthN3RZ7zam82Tp4oWYMU3n03hMpQTfr+wB17Qzuw5N
	HLDGMnzVj3wf8rydBz22c+heuctU6DtZM/Go4AGy9wBvVDYSkBWbcTNJ4BK54+WzuwEVjaUmfINmL
	Rr0XR8/3epXanV9pnW/aTm6c1i/kOT1sts2t0TMhzczOTyc+/2wCPKM9BtBp7w23NEXn2jKaa1IB6
	7JaDjZjoqgyEtbyfpnA8fI+WkpfyKyBR+JvCk+xo3oks31Qa+fpKkDS7GhUUZPwQJF7MYTVn7xvGt
	bc2/h2yrZuK0D67THAdUrpNo8hDl1RlWTgukkLP9HFfyZfjwADsLmocGouEgH5F/7eOn0Lur+9Ph1
	k7g5X8hW4I0XhjgKPv/ZTh5t;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xboQj-000000023R2-35FH;
	Fri, 11 Dec 2026 00:24:09 +0000
Message-ID: <39dc59c0-162c-4add-a9ab-fbfa3089a2e5@samba.org>
Date: Fri, 11 Dec 2026 01:24:09 +0100
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Fwd: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
To: Roman Gushchin <roman@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, sashiko@lists.linux.dev
References: <sashiko-outbox-245836@kernel.org>
 <90c481a1-9d53-4f2f-937d-c59121942673@samba.org>
 <4938508f8c4c862a43b0674a07c44123@manguebit.org>
 <7ia48q25ho2z.fsf@castle.c.googlers.com>
 <d85bfa62-ae92-427d-9f4d-b93e445612d9@samba.org>
 <7ia4o6atap7w.fsf@castle.c.googlers.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <7ia4o6atap7w.fsf@castle.c.googlers.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

thanks a lot for granting me access to the CIFS and KSMBD bugs
(2030875c69cf "project: grant metze@samba.org access to SMB client
and server bugs"), I can see them now and select which subsystems
are displayed.

But I noticed a problem with the subsystem selection: if I select only
"SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)"
no bug is listed at all, although several bugs are attributed to it
(together with CIFS or KSMBD). Selecting only CIFS or only KSMBD
works, as does "Select All".

With the help of Claude I looked at the code, and it seems the
problem is the comma in the SMBDIRECT section title: the bug list
in static/index.html sends the selected subsystems joined with ','
and the server splits the subsystems parameter at each ',' again.
So the SMBDIRECT title is split into "SMBDIRECT (RDMA Stream
Transport with Read/Write-Offload" and "MS-SMBD)", which no bug has.
This would affect every MAINTAINERS section with a comma in its title.

The server code (in src/server.rs, where the subsystems parameter is
parsed) seems to already accept a JSON array if the value starts with
'[', so Claude proposed this change for the web UI:

--- a/static/index.html
+++ b/static/index.html
@@ -2033,7 +2033,12 @@
                          state.selectedSubsystems.size === state.bugSubsystemsList.length &&
                          state.bugSubsystemsList.every(s => state.selectedSubsystems.has(s.name));
                      if (!allSelected) {
-                        url += `&subsystems=${encodeURIComponent(Array.from(state.selectedSubsystems).join(','))}`;
+                        // A JSON array, as MAINTAINERS section titles
+                        // may contain commas, e.g. "SMBDIRECT (RDMA
+                        // Stream Transport with Read/Write-Offload,
+                        // MS-SMBD)", which a comma-separated list
+                        // would split.
+                        url += `&subsystems=${encodeURIComponent(JSON.stringify(Array.from(state.selectedSubsystems)))}`;
                      }
                  } else if (state.bugSubsystem) {
                      url += `&subsystem=${encodeURIComponent(state.bugSubsystem)}`;

But I have no clue about Rust (and not much about the web UI), so I
can't really judge whether this is correct or the right way to fix
it, and it's not tested. Please treat it only as a hint where the
problem might be.

Thanks!
metze

Am 10.12.26 um 02:39 schrieb Roman Gushchin:
> Stefan Metzmacher <metze@samba.org> writes:
> 
>> Hi Roman,
>>
>>>> Stefan Metzmacher <metze@samba.org> writes:
>>>>
>>>>> I'm wondering if linux-cifs should also have similar setting
>>>>> for sashiko like linux-rdma. I find it useful to get the report
>>>>> by mail, it also means it's obvious that a vN+1 posting is needed.
>>>>> before starting to review.
>>>>>
>>>>> What do you think?
>>>>
>>>> Yes, I find it very useful, too.
>>>>
>>>> Roman, could you please set up
>>>>
>>>>           linux-cifs@vger.kernel.org
>>>>
>>>> to receive sashiko's review over email?
>>> Sure, done. Will roll out it tomorrow.
>>
>> Thanks!
>>
>> So far I'm able to see bugs found by sashiko for the smbdirect code,
>> most likely because I'm listed there as reviewer.
>>
>> Would it be possible that I can get access to the smb client and server bugs,
>> while not listed on the specific MAINTAINERS sections
>> (and I prefer to not being listed as reviewer there)
>>
>> If there's an easy have to archive that, it would be great,
>> if not that's also fine.
>>
>> metze
> 
> Hello!
> 
> I can grant you access if there is an explicit ack from corresponding
> maintainers. Please, send an email with me and them in cc and ask them
> to confirm.
> 
> Thank you!

