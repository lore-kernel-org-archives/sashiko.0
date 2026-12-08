Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738876;
	b=Z/8j+ZSoKEyEbmuVsRvQmXaDr8ySLSjFKxhw+uQ0YcOgWGjTugY2BB7R02hThR9zi+YC
	 cZ2BrQehjImWMhP2mhleC1+/syGkWYsidrRxWoND7Bqasc01rIvWKnGN/GH9uxNY17HID
	 S8Vyt9zj0mkpLjF7/eTQanH+b/WJlZbnCv7PsylnkmO2cOsIhe4TqB3QHxOPSFVEFfB5c
	 kuVL3ivAHC6yL+j83M8Q5sb7QMxHwdTYFTKGsCoWvSGrBINZ1FJAQZS+fLZMFw1DozC5N
	 KWO/Jb++AxCvH+LiXINzE8mkEmkhRvs27mMbHXqcheeGpGuvu9Pd+Tfb24z2kUuNMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i99RCcWKLZ5+pKQdH6WY0hZGwKMlGlqc/ooJJriU2Uo=;
	b=uhPBx4ZAI4Rvhe8peXlNvG2QxGjbu9jeL5+Ez/71o683hzSPNWgyVJDZuE7n//Wdgzgp
	 zP8KivF9iGuJLIW7p/0fdYB4rjAjeP5BWLyaIOATZnmpOS8ZBKAtNBvK0shw6OxmsqdP/
	 8YQRbES6101gX9sNkG55LPIWr7ILm5zsAuxrzRq94fRSGC6P7bO2lJUpWWA0N8e0WVRy+
	 DI5J66LZ9YHbgdRs1qCNKkWoz4h5MupBEVZLdRjfgClOKNXqeQjHuWScpPKMJ1W25/5m6
	 8IHYGj5mZHdnWvMs835KKEIxJXBSWIc/BSQgXl3Mq8pCeJ9BZwb/MINepTZX6KmRqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J0F4Glnd;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5B160A5BE7
	for <sashiko@lists.linux.dev>; Tue,  8 Dec 2026 14:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5B160A5BE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J0F4Glnd
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c504707acfeso32338266b.1
        for <sashiko@lists.linux.dev>; Tue, 08 Dec 2026 06:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796738872; x=1797343672; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i99RCcWKLZ5+pKQdH6WY0hZGwKMlGlqc/ooJJriU2Uo=;
        b=J0F4GlndZrR/Qfx9P3S2b9l8HzbLIYGtTEIN+h/uhx/RKab/dYTDjOoy/lq+U2EdlB
         sJ8OcJAAhxeN6v4sjT2AQe17SQE8lB+mMJxI78Sd7MQlYfSHRBxD2fJUPgzICINvRPM4
         qTf/hZjbap+CkIEsSI3rWp9LBtTbQb0l657S6RT4woawki6SqyB4GDiH0ncKWdYP0KrE
         aNAXUgfzRU4cLWu+4pprEZvaW0GgCCDKDaqNjc+fmZ1UpCRlewQOYJUkqTY9FAimhORS
         GcVCty5HIxkXnAGFsWEagel3EBOsttkOiPYJ9ZixRH81wa8MzDa+xRzxdrF+Aa9t0XwE
         XVxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738872; x=1797343672;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i99RCcWKLZ5+pKQdH6WY0hZGwKMlGlqc/ooJJriU2Uo=;
        b=aY84dVgD0AB8ApdL3Lca3Fq/T4kZxswDsrU2kfch3VHcS64ELIlB0P0S5+lRUHoWGX
         NeQFEe9bj9TZnHyPz5AjOVifrqtXfleXv0oHBm754aJyy9l5GiWH/L0SiDk7twOXRgZz
         eErtP2SJ48MYXxsT5OvYrOwGFtCTNrp+nA9q2bWeRHF7M52Y8WLaowQfmKluoQFqAHro
         RRvk08oypeyoRur999fXZEmzZzu5leict+V8VC/yuyJ0tUj8FCUlUJONQJ1VbSEyVCf7
         /QsGrUBtaW5H6WWG5aKqCwOAATamimlYv02tjfWRFJMU4otKykXoAeHty7d/C75xeyfo
         uEYA==
X-Gm-Message-State: APuU4Z+DMEMJFtkm8or+gzxVrI1YYaivApbLOy5xiN8Pqko53rBgMtYk
	lOqMPiD9yMgAoxRIVoQut7HjzrN88F3vM3JZo3Hxpas+G/diyw6OMXq8qepU2VaqZIJPACLX/mI
	NHpHsYWs=
X-Gm-Gg: AZFdTZfcrQXoXDjOxfj5rddUb/AlzIVONB5rFXWQZYmCse4zXhvYdsKvJT5Ymj1Ubdw
	9Rg9Z5866x7aYB2wBFIgR9p77gDdUe7YdPuqpVgC4s0PbWMPvnvLbyGJpXwZS1B7EvRd7m93Brk
	fU2K/8CD1OsPc3nU7WPHDOc70dIOjxqKDnjsGDSD022PK253LaBms236/ZUW345GRa/3S2KLJOq
	5DfxUAFLUAi5fykjI4Zq+uWEP74HI1Gv7KZiobM3XyMNn6zOKV2mKRbwTVTsbVMmIlpW10utQmp
	13RFkf5GTkdSZb4L8MNHhExevgl5XzURubKlzmcVjCMr6mhfh/qi6dtr6lHs6D8LcWE2crmFI9P
	GRGp2073ZJIgRDJIP0tAtvVBx2MbmTqp/qLl5dI82QHdpl/aNxN5EpO5RKeYEXPysgccOTpSB7H
	Yp2kbkLA2PGgwrDiwWi9rvA+D1OetCFQtD2ojJ/bzPUuGI4GjyRwKshQPC5OL0uTvQcSz6FJjOb
	AwK13fbDDA8qmdECtqqZBm4AIQjc04+P3LrIjwy/FAwNCqvxRv4Veivq2zirbY3oIc1fOKiHHS3
	NaKBGD4LZtz4D9AwpUiTXcDEbtjsjCiVgQ==
X-Received: by 2002:a17:907:bb97:b0:c51:8bf:9f22 with SMTP id a640c23a62f3a-c52b179a406mr760674566b.2.1796738872098;
        Tue, 08 Dec 2026 06:07:52 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm4616103a91.1.2026.12.08.06.07.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:07:51 -0800 (PST)
Message-ID: <5102549d-2e4d-49f3-ad7f-083f514e16ff@suse.com>
Date: Tue, 8 Dec 2026 22:07:47 +0800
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
Subject: Re: could you open a ticket for configuring sashiko
From: Heming Zhao <heming.zhao@suse.com>
To: sashiko@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>,
 roman.gushchin@linux.dev
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 roman@kernel.org
References: <d2ebd8e8-5110-4c70-a7ce-47b6379d18aa@suse.com>
Content-Language: en-US
In-Reply-To: <d2ebd8e8-5110-4c70-a7ce-47b6379d18aa@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Oh~~, sorry, I just noticed the subject of this mail is wrong.
I originally planned to ask Joseph to open a PR, but I ended up doing it
myself and forgot to update the subject.

Anyway, refer the mail history, I have opened the PR.
btw, Joseph also sent an email to this list earlier and followed up with a
'ping' today.

- Heming

On 12/4/26 00:10, Heming Zhao wrote:
> Hi Roman,
> 
> I created a PR to enable Sashiko review results for the ocfs2-devel mailing list
> and the recipients.
> 
> PS: Joseph, Mark and Joel are the ocfs2 maintainers.
> 
> PR: https://github.com/sashiko-dev/sashiko/pull/990
> 
> Thanks,
> Heming

